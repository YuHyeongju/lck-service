$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$source = Join-Path $root 'final-project-source'
$javaHome = Join-Path $root 'tools\jdk-11'
$mavenHome = Join-Path $root 'tools\maven'

$env:JAVA_HOME = $javaHome
$env:Path = "$javaHome\bin;$mavenHome\bin;$env:Path"

Push-Location $source
try {
    mvn clean -DskipTests package
}
finally {
    Pop-Location
}
