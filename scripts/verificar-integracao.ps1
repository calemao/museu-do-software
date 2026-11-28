# Confere a API em execucao (integracao real: Spring Boot + Flyway + H2) e, opcionalmente, o banco.
#
# 1) Com a API rodando (cd api; mvn spring-boot:run), em outro terminal, na raiz do repositorio:
#      powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1
#    Opcional: -Api http://localhost:8080  -App http://localhost:4200
#
# 2) Com a API PARADA (o H2 em arquivo fica bloqueado enquanto ela roda), para consultar o banco:
#      powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1 -Banco
#    Usa o h2-*.jar que o Maven ja baixou em %USERPROFILE%\.m2. Somente leitura: nada e apagado.

param(
    [string]$Api = 'http://localhost:8080',
    [string]$App = 'http://localhost:4200',
    [switch]$Banco
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$script:ok = 0
$script:falhas = @()

function Conferir([bool]$condicao, [string]$descricao) {
    if ($condicao) { $script:ok++; Write-Host "  OK     $descricao" -ForegroundColor Green }
    else { $script:falhas += $descricao; Write-Host "  FALHOU $descricao" -ForegroundColor Red }
}

function Obter([string]$rota) {
    return Invoke-RestMethod -Uri ($Api + $rota) -Method Get -TimeoutSec 15
}

if ($Banco) {
    $jar = Get-ChildItem -Path (Join-Path $env:USERPROFILE '.m2\repository\com\h2database\h2') -Recurse -Filter 'h2-*.jar' -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notmatch 'sources|javadoc' } | Sort-Object FullName | Select-Object -Last 1
    if (-not $jar) { Write-Host 'Nao encontrei o h2-*.jar em .m2. Rode antes .\scripts\verificar.ps1.'; exit 1 }
    $arquivo = Join-Path $raiz 'api\data\museu'
    if (-not (Test-Path ($arquivo + '.mv.db'))) { Write-Host "Banco nao encontrado em $arquivo.mv.db (a API ainda nao rodou?)"; exit 1 }
    $url = "jdbc:h2:file:$arquivo;MODE=PostgreSQL;ACCESS_MODE_DATA=r"
    $consultas = @(
        'SELECT "version", "description", "type", "success" FROM "flyway_schema_history" ORDER BY "installed_rank"',
        'SELECT COUNT(*) AS eventos, SUM(CASE WHEN texto IS NOT NULL THEN 1 ELSE 0 END) AS com_texto FROM evento',
        'SELECT COUNT(*) AS imagens, SUM(CASE WHEN provisoria THEN 1 ELSE 0 END) AS provisorias FROM midia',
        'SELECT e.slug, m.ordem, m.provisoria, m.licenca FROM midia m JOIN evento e ON e.id = m.evento_id ORDER BY e.slug, m.ordem',
        'SELECT tipo_evento, COUNT(*) AS total FROM interacao GROUP BY tipo_evento ORDER BY total DESC'
    )
    Write-Host "Banco: $arquivo (somente leitura)  |  H2: $($jar.Name)"
    foreach ($sql in $consultas) {
        Write-Host ''
        Write-Host "> $sql" -ForegroundColor Cyan
        & java -cp $jar.FullName org.h2.tools.Shell -url $url -user sa -password '' -sql $sql
    }
    exit 0
}

Write-Host "API: $Api"
try { $periodos = Obter '/api/periodos' }
catch { Write-Host "A API nao respondeu em $Api. Inicie com: cd api; mvn spring-boot:run" -ForegroundColor Red; exit 1 }

Write-Host '== Conteudo'
Conferir ($periodos.Count -eq 5) "5 periodos (veio $($periodos.Count))"
$eventos = Obter '/api/eventos'
Conferir ($eventos.Count -eq 68) "68 eventos (veio $($eventos.Count))"

$ampliados = @{
    'note-g-de-ada-lovelace' = 3; 'censo-brasileiro-com-cartoes-perfurados' = 1; 'unix' = 2; 'world-wide-web' = 1
    'urna-eletronica-brasileira' = 2; 'turing-on-computable-numbers' = 1; 'first-draft-of-a-report-on-the-edvac' = 2
    'fortran' = 1; 'cobol-codasyl' = 1; 'linguagem-c' = 1
    'projeto-gnu' = 1; 'linux' = 2; 'java' = 1; 'pix' = 0; 'lancamento-do-chatgpt' = 1
}
$interativos = @{ 'projeto-gnu' = 'camadas-gnu-linux'; 'linux' = 'camadas-gnu-linux'; 'java' = 'jvm'; 'pix' = 'fluxo-pix'; 'lancamento-do-chatgpt' = 'fluxo-llm' }
foreach ($slug in ($ampliados.Keys | Sort-Object)) {
    $e = Obter "/api/eventos/$slug"
    $imgs = @($e.midias).Count
    $passou = ($e.texto -ne $null) -and ($e.texto.Length -gt 1000) -and ($imgs -eq $ampliados[$slug]) -and (@($e.fontes).Count -ge 3)
    Conferir $passou "$slug : texto, $imgs imagem(ns), $(@($e.fontes).Count) fontes"
    if ($interativos.ContainsKey($slug)) {
        Conferir ($e.texto.Contains('[[interativo ' + $interativos[$slug] + ']]')) "$slug : bloco interativo $($interativos[$slug])"
    }
}
$linux = Obter '/api/eventos/linux'
Conferir ($linux.midias[0].provisoria -eq $true -and $linux.midias[1].provisoria -eq $false) 'linux : imagem 1 provisoria, imagem 2 nao'

Write-Host '== Busca'
$b = Obter '/api/busca?q=bytecode'
Conferir (@($b.eventos | Where-Object { $_.slug -eq 'java' }).Count -eq 1) 'busca "bytecode" encontra java (texto ampliado)'
$b = Obter '/api/busca?q=pix'
Conferir (@($b.eventos | Where-Object { $_.slug -eq 'pix' }).Count -eq 1) 'busca "pix" encontra pix'
$b = Obter '/api/busca?q=interativo'
Conferir (@($b.eventos).Count -eq 0) 'marcacoes [[...]] nao entram na busca'

Write-Host '== Registro de interacoes'
$sessao = Invoke-RestMethod -Uri "$Api/api/sessoes" -Method Post -ContentType 'application/json' -Body '{"dispositivo":"verificacao"}'
Conferir ($sessao.id.Length -eq 36) "sessao criada ($($sessao.id))"
$corpo = @{ sessaoId = $sessao.id; tipoEvento = 'ABRIR_EVENTO'; tela = 'verificacao'; alvoTipo = 'EVENTO'; alvoId = 'pix' } | ConvertTo-Json
$i = Invoke-RestMethod -Uri "$Api/api/interacoes" -Method Post -ContentType 'application/json' -Body $corpo
Conferir ($i.id -gt 0) "interacao registrada (id $($i.id))"
$est = Obter '/api/estatisticas'
Conferir ($est.totalInteracoes -ge 1) "estatisticas: $($est.totalSessoes) sessoes, $($est.totalInteracoes) interacoes"

Write-Host '== Documentacao e front-end'
try { $sw = Invoke-WebRequest -UseBasicParsing -Uri "$Api/swagger-ui.html" -TimeoutSec 10; Conferir ($sw.StatusCode -eq 200) 'Swagger em /swagger-ui.html' }
catch { Conferir $false 'Swagger em /swagger-ui.html' }
try {
    $front = Invoke-WebRequest -UseBasicParsing -Uri $App -TimeoutSec 10
    Conferir ($front.StatusCode -eq 200) "Angular respondendo em $App"
    $proxy = Invoke-RestMethod -Uri "$App/api/periodos" -TimeoutSec 10
    Conferir ($proxy.Count -eq 5) 'proxy do Angular /api -> 8080'
} catch { Write-Host "  (Angular nao esta rodando em $App; inicie com: cd app; npm start)" -ForegroundColor Yellow }

Write-Host ''
Write-Host "$($script:ok) verificacoes ok, $($script:falhas.Count) falha(s)."
if ($script:falhas.Count -gt 0) { $script:falhas | ForEach-Object { Write-Host " - $_" }; exit 1 }
exit 0
