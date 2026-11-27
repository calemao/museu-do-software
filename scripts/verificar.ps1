# Verifica o projeto: instala o Maven se faltar e roda os testes da API.
# Uso (na raiz do repositorio):
#   powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1
# O resultado completo fica em .verificacao\resultado.log

param(
    [string]$Alvo = 'api',
    [string]$Comando = 'test'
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
    Registrar "== mvn $Comando"
    $codigo = Executar $mvn @('-B', '-f', $pom, $Comando)
} elseif ($Alvo -eq 'app') {
    Push-Location $projeto
    Registrar "== npm test"
    $codigo = Executar 'npm' @('test', '--', '--watchAll=false')
    Pop-Location
} else {
    Registrar "Alvo desconhecido: $Alvo"; exit 1
}

Registrar ("Codigo de saida: " + $codigo)
Registrar ("Fim: " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
exit $codigo
