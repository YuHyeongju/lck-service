$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$javaHome = Join-Path $root 'tools\jdk-11'

$processes = Get-Process -Name java -ErrorAction SilentlyContinue |
    Where-Object { $_.Path -like "$javaHome*" }

if ($processes) {
    $processes | Stop-Process -Force
    Write-Host 'Stopped local Tomcat.'
}
else {
    Write-Host 'No local Tomcat process found.'
}
