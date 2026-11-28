# Verifica o projeto: instala o Maven se faltar e roda os testes da API.
# Uso (na raiz do repositorio):
#   powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1
#   powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1 -Cobertura   (mede a cobertura com JaCoCo)
# O resultado completo fica em .verificacao\resultado.log

param(
    [string]$Alvo = 'api',
    [string]$Comando = 'test',
    [switch]$Cobertura
)

$ErrorActionPreference = 'Continue'
$raiz = Split-Path -Parent $PSScriptRoot
$pasta = Join-Path $raiz '.verificacao'
New-Item -ItemType Directory -Force $pasta | Out-Null
$log = Join-Path $pasta 'resultado.log'
'' | Out-File $log -Encoding utf8

function Registrar([string]$texto) {
    Write-Host $texto
    $texto | Out-File $log -Append -Encoding utf8
}

function Executar([string]$exe, [string[]]$argumentos) {
    & $exe @argumentos 2>&1 | ForEach-Object {
        $linha = $_.ToString()
        Write-Host $linha
        $linha | Out-File $log -Append -Encoding utf8
    }
    return $LASTEXITCODE
}

Registrar ("Inicio: " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
Registrar "== Java"
Executar 'java' @('-version') | Out-Null

# Localiza ou instala o Maven em C:\Dev\tools
$mvn = $null
$cmd = Get-Command mvn -ErrorAction SilentlyContinue
if ($cmd) { $mvn = $cmd.Source }
if (-not $mvn) {
    $versao = '3.9.11'
    $destino = 'C:\Dev\tools'
    $pastaMaven = Join-Path $destino ("apache-maven-" + $versao)
    $exe = Join-Path $pastaMaven 'bin\mvn.cmd'
    if (-not (Test-Path $exe)) {
        Registrar "== Baixando Maven $versao"
        New-Item -ItemType Directory -Force $destino | Out-Null
        $zip = Join-Path $destino 'maven.zip'
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -UseBasicParsing -Uri "https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/$versao/apache-maven-$versao-bin.zip" -OutFile $zip
        Expand-Archive -Path $zip -DestinationPath $destino -Force
        Remove-Item $zip -Force
    }
    $mvn = $exe
}
Registrar "== Maven: $mvn"
Executar $mvn @('-v') | Out-Null

$projeto = Join-Path $raiz $Alvo
if ($Alvo -eq 'api') {
    $pom = Join-Path $projeto 'pom.xml'
    if (-not (Test-Path $pom)) { Registrar "Ainda nao existe api\pom.xml"; exit 1 }
    $argumentos = @('-B', '-f', $pom)
    if ($Cobertura) { $argumentos += '-Pcobertura' }
    $argumentos += $Comando
    Registrar ("== mvn " + ($argumentos -join ' '))
    $codigo = Executar $mvn $argumentos
    $csv = Join-Path $projeto 'target\site\jacoco\jacoco.csv'
    if ($Cobertura -and (Test-Path $csv)) {
        $linhas = Import-Csv $csv
        $cob = ($linhas | Measure-Object LINE_COVERED -Sum).Sum
        $falta = ($linhas | Measure-Object LINE_MISSED -Sum).Sum
        $ramCob = ($linhas | Measure-Object BRANCH_COVERED -Sum).Sum
        $ramFalta = ($linhas | Measure-Object BRANCH_MISSED -Sum).Sum
        if (($cob + $falta) -gt 0) {
            Registrar ("== Cobertura de linhas: {0:N1}% ({1} de {2})" -f (100 * $cob / ($cob + $falta)), $cob, ($cob + $falta))
        }
        if (($ramCob + $ramFalta) -gt 0) {
            Registrar ("== Cobertura de desvios (if/else): {0:N1}% ({1} de {2})" -f (100 * $ramCob / ($ramCob + $ramFalta)), $ramCob, ($ramCob + $ramFalta))
        }
        Registrar ("== Relatorio: " + (Join-Path $projeto 'target\site\jacoco\index.html'))
    }
} elseif ($Alvo -eq 'app') {
    Push-Location $projeto
    Registrar "== npm test"
    $codigo = Executar 'npm' @('test', '--', '--watch=false')
    Pop-Location
} else {
    Registrar "Alvo desconhecido: $Alvo"; exit 1
}

Registrar ("Codigo de saida: " + $codigo)
Registrar ("Fim: " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
exit $codigo
