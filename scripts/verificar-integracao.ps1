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
    # Usa a mesma versao do H2 que o projeto usa (a do Spring Boot), se estiver no .m2; senao, a mais nova.
    $pastaH2 = Join-Path $env:USERPROFILE '.m2\repository\com\h2database\h2'
    $jars = @(Get-ChildItem -Path $pastaH2 -Recurse -Filter 'h2-*.jar' -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notmatch 'sources|javadoc' } | Sort-Object { [version]($_.Directory.Name -replace '[^0-9.]', '') })
    if ($jars.Count -eq 0) { Write-Host 'Nao encontrei o h2-*.jar em .m2. Rode antes .\scripts\verificar.ps1.'; exit 1 }
    $jar = $jars | Where-Object { $_.Directory.Name -eq '2.3.232' } | Select-Object -First 1
    if (-not $jar) { $jar = $jars[-1] }
    $arquivo = Join-Path $raiz 'api\data\museu'
    if (-not (Test-Path ($arquivo + '.mv.db'))) { Write-Host "Banco nao encontrado em $arquivo.mv.db (a API ainda nao rodou?)"; exit 1 }
    $url = "jdbc:h2:file:$($arquivo -replace '\\', '/');MODE=PostgreSQL;ACCESS_MODE_DATA=r"
    # As consultas vao num arquivo: o PowerShell 5.1 remove as aspas duplas e descarta argumentos vazios
    # quando chama programas externos, o que quebrava o -sql e o -password ''. O RunScript le o arquivo.
    $consultas = @(
        'SELECT "version", "description", "type", "success" FROM "flyway_schema_history" ORDER BY "installed_rank";',
        'SELECT COUNT(*) AS eventos, SUM(CASE WHEN texto IS NOT NULL THEN 1 ELSE 0 END) AS com_texto FROM evento;',
        'SELECT COUNT(*) AS imagens, SUM(CASE WHEN provisoria THEN 1 ELSE 0 END) AS provisorias FROM midia;',
        'SELECT COUNT(DISTINCT evento_id) AS eventos_com_imagem FROM midia;',
        'SELECT e.slug FROM evento e WHERE e.texto IS NULL OR NOT EXISTS (SELECT 1 FROM midia m WHERE m.evento_id = e.id) ORDER BY e.slug;',
        'SELECT COUNT(*) AS fontes_dos_textos FROM fonte WHERE origem = ''texto'';',
        'SELECT tipo_evento, COUNT(*) AS total FROM interacao GROUP BY tipo_evento ORDER BY total DESC;'
    )
    $script = Join-Path $env:TEMP 'museu-consultas.sql'
    [System.IO.File]::WriteAllText($script, ($consultas -join "`r`n"), (New-Object System.Text.UTF8Encoding $false))
    Write-Host "Banco: $arquivo (somente leitura)  |  H2: $($jar.Name)"
    Write-Host '(a ultima consulta lista os verbetes sem texto ou sem imagem; vazia = todos completos)'
    & java -cp $jar.FullName org.h2.tools.RunScript -url $url -user sa -script $script -showResults
    $codigo = $LASTEXITCODE
    Remove-Item $script -ErrorAction SilentlyContinue
    exit $codigo
}

Write-Host "API: $Api"
try { $periodos = Obter '/api/periodos' }
catch { Write-Host "A API nao respondeu em $Api. Inicie com: cd api; mvn spring-boot:run" -ForegroundColor Red; exit 1 }

Write-Host '== Conteudo'
Conferir ($periodos.Count -eq 5) "5 periodos (veio $($periodos.Count))"
$eventos = Obter '/api/eventos'
Conferir ($eventos.Count -eq 71) "71 eventos (veio $($eventos.Count))"

$ampliados = @{
    'note-g-de-ada-lovelace' = 3; 'censo-brasileiro-com-cartoes-perfurados' = 1; 'unix' = 2; 'world-wide-web' = 1
    'urna-eletronica-brasileira' = 2; 'turing-on-computable-numbers' = 1; 'first-draft-of-a-report-on-the-edvac' = 2
    'fortran' = 1; 'cobol-codasyl' = 1; 'linguagem-c' = 1
    'projeto-gnu' = 1; 'linux' = 2; 'java' = 1; 'pix' = 1; 'lancamento-do-chatgpt' = 1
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
Conferir ($linux.midias[0].provisoria -eq $false -and $linux.midias[1].provisoria -eq $false) 'linux : licencas das 2 imagens conferidas'
$patinho = Obter '/api/eventos/patinho-feio'
Conferir ($patinho.midias[0].provisoria -eq $false) 'patinho-feio : foto da Poli/USP com uso permitido (nao provisoria)'
$semImagemAntes = @('advpl-advanced-protheus-language','tl-plus-plus-tlpp-a-evolucao-do-advpl','marco-civil-da-internet-lei-12-965','booknet-primeira-loja-virtual-brasileira','maritalk-e-sabia-maritaca-ai','amazonia-ia-widelabs','fusp-compilador-fortran-de-valdemar-setzer-na-usp','sox-sistema-operacional-da-cobra-compativel-com-unix','fundacao-da-abes')
$comImagem = @($semImagemAntes | Where-Object { @((Obter "/api/eventos/$_").midias).Count -gt 0 }).Count
Conferir ($comImagem -eq 9) "9 verbetes que estavam sem imagem agora tem imagem (veio $comImagem)"
$amazonia = Obter '/api/eventos/amazonia-ia-widelabs'
Conferir ($amazonia.dataExibicao -eq '08/2024') "amazonia-ia-widelabs : data revista para 08/2024 (veio $($amazonia.dataExibicao))"

Write-Host '== Ordem cronologica'
$crescente = $true
for ($i = 1; $i -lt $eventos.Count; $i++) { if ([int64]$eventos[$i].chaveCronologica -le [int64]$eventos[$i - 1].chaveCronologica) { $crescente = $false } }
Conferir $crescente "linha do tempo em ordem crescente ($($eventos[0].dataExibicao) ate $($eventos[$eventos.Count - 1].dataExibicao))"
$meio = Obter "/api/eventos/$($eventos[1].slug)"
Conferir ($meio.anterior.slug -eq $eventos[0].slug -and $meio.proximo.slug -eq $eventos[2].slug) "anterior/proximo de $($eventos[1].slug)"
$cron = @((Obter '/api/busca?q=linux&ordem=cronologica').eventos)
$okBusca = $cron.Count -gt 1
for ($i = 1; $i -lt $cron.Count; $i++) { if ([int64]$cron[$i].chaveCronologica -le [int64]$cron[$i - 1].chaveCronologica) { $okBusca = $false } }
Conferir $okBusca "busca com ordem=cronologica ($($cron.Count) resultados em ordem)"
$totvs = Obter '/api/exposicoes/software-de-gestao-brasileiro'
Conferir (@($totvs.eventos).Count -eq 4) 'exposicao Software de gestao feito no Brasil: 4 verbetes'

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
foreach ($rota in @('/swagger-ui.html', '/swagger-claro', '/v3/api-docs')) {
    try {
        $r = Invoke-WebRequest -UseBasicParsing -Uri ($Api + $rota) -TimeoutSec 10
        Conferir ($r.StatusCode -eq 200) "documentacao em $rota (HTTP $($r.StatusCode))"
    } catch {
        $st = if ($_.Exception.Response) { [int]$_.Exception.Response.StatusCode } else { $_.Exception.Message }
        Conferir $false "documentacao em $rota (HTTP $st)"
    }
}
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
