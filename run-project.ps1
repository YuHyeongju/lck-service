param(
    [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$source = Join-Path $root 'final-project-source'
$tomcat = Join-Path $root 'tools\tomcat9'
$javaHome = Join-Path $root 'tools\jdk-11'
$war = Join-Path $source 'target\teamProject-1.0.0-BUILD-SNAPSHOT.war'
$webapps = Join-Path $tomcat 'webapps'
$rootWar = Join-Path $webapps 'ROOT.war'
$rootApp = Join-Path $webapps 'ROOT'

if (!$SkipBuild -or !(Test-Path -LiteralPath $war)) {
    & (Join-Path $root 'build-project.ps1')
}

Get-Process -Name java -ErrorAction SilentlyContinue |
    Where-Object { $_.Path -like "$javaHome*" } |
    Stop-Process -Force

Start-Sleep -Seconds 1

foreach ($path in @($rootApp, $rootWar)) {
    if (Test-Path -LiteralPath $path) {
        Remove-Item -LiteralPath $path -Recurse -Force
    }
}

if (!(Test-Path -LiteralPath 'C:\upload')) {
    New-Item -ItemType Directory -Path 'C:\upload' | Out-Null
}

Copy-Item -LiteralPath $war -Destination $rootWar -Force

$env:JAVA_HOME = $javaHome
$env:CATALINA_HOME = $tomcat
$env:CATALINA_BASE = $tomcat

Start-Process `
    -FilePath (Join-Path $tomcat 'bin\catalina.bat') `
    -ArgumentList 'run' `
    -WorkingDirectory $tomcat `
    -RedirectStandardOutput (Join-Path $tomcat 'logs\run-project-stdout.log') `
    -RedirectStandardError (Join-Path $tomcat 'logs\run-project-stderr.log') `
    -WindowStyle Hidden

Write-Host 'Starting Tomcat on http://localhost:8080/'
