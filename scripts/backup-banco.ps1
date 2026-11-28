# Copia de seguranca do banco H2 local (api\data), fora do repositorio.
# Nao apaga nem altera nada em api\data ao fazer o backup.
#
# Uso (na raiz do repositorio, com a API PARADA):
#   powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1
#       cria ..\_backup\museu-api-data-AAAAMMDD-HHMMSS e confere o SHA-256 de cada arquivo
#   powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1 -Destino D:\backups
#
#   powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1 -Restaurar <pasta-do-backup>
#       guarda antes uma copia do banco atual e depois copia o backup para api\data
#
# Com a API rodando, o Windows bloqueia o arquivo do banco e a copia sai vazia:
# o script confere isso antes de criar qualquer pasta.

param(
    [string]$Destino = '',
    [string]$Restaurar = ''
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$origem = Join-Path $raiz 'api\data'
if (-not $Destino) { $Destino = Join-Path (Split-Path -Parent $raiz) '_backup' }

function Exigir-Livre([string]$pasta) {
    foreach ($arq in Get-ChildItem $pasta -File) {
        try {
            $f = [System.IO.File]::Open($arq.FullName, 'Open', 'Read', 'None')
            $f.Close()
        } catch {
            Write-Host "O arquivo $($arq.Name) esta em uso. Pare a API (Ctrl+C no terminal do mvn spring-boot:run) e rode de novo." -ForegroundColor Red
            exit 1
        }
    }
}

function Copiar-Conferindo([string]$de, [string]$para) {
    $arquivos = Get-ChildItem $de -File
    if (-not $arquivos) { Write-Host "Nada para copiar em $de" -ForegroundColor Red; exit 1 }
    New-Item -ItemType Directory -Force $para | Out-Null
    foreach ($arq in $arquivos) {
        $alvo = Join-Path $para $arq.Name
        Copy-Item $arq.FullName $alvo -Force
        $h1 = (Get-FileHash $arq.FullName -Algorithm SHA256).Hash
        $h2 = (Get-FileHash $alvo -Algorithm SHA256).Hash
        if ($h1 -ne $h2 -or (Get-Item $alvo).Length -eq 0) {
            Write-Host "A copia de $($arq.Name) nao confere com o original." -ForegroundColor Red
            exit 1
        }
        Write-Host ("  {0}  {1:N0} bytes  SHA-256 {2}" -f $arq.Name, $arq.Length, $h1)
    }
}

if (-not (Test-Path (Join-Path $origem 'museu.mv.db'))) {
    Write-Host "Banco nao encontrado em $origem" -ForegroundColor Red
    exit 1
}
Exigir-Livre $origem
$carimbo = Get-Date -Format 'yyyyMMdd-HHmmss'

if ($Restaurar) {
    if (-not (Test-Path (Join-Path $Restaurar 'museu.mv.db'))) {
        Write-Host "Backup invalido (falta museu.mv.db): $Restaurar" -ForegroundColor Red
        exit 1
    }
    $resposta = Read-Host "Restaurar $Restaurar em api\data? O banco atual sera guardado antes. Digite SIM para continuar"
    if ($resposta -ne 'SIM') { Write-Host 'Cancelado.'; exit 0 }
    $antes = Join-Path $Destino ('museu-api-data-antes-de-restaurar-' + $carimbo)
    Write-Host "Guardando o banco atual em $antes"
    Copiar-Conferindo $origem $antes
    Write-Host "Restaurando a partir de $Restaurar"
    Copiar-Conferindo $Restaurar $origem
    Write-Host 'Banco restaurado. Suba a API normalmente.' -ForegroundColor Green
    exit 0
}

$pasta = Join-Path $Destino ('museu-api-data-' + $carimbo)
Write-Host "Copiando api\data para $pasta"
Copiar-Conferindo $origem $pasta
Write-Host "Backup criado e conferido em: $pasta" -ForegroundColor Green
exit 0
