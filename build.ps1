$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$maven = Get-Command mvn.cmd -ErrorAction SilentlyContinue
if ($maven) {
    $mavenPath = $maven.Source
} else {
    $toolsDir = Join-Path $root '.tools'
    $mavenPath = Join-Path $toolsDir 'apache-maven-3.9.11\bin\mvn.cmd'
    if (!(Test-Path $mavenPath)) {
        New-Item -ItemType Directory -Force $toolsDir | Out-Null
        $zip = Join-Path $toolsDir 'maven.zip'
        Invoke-WebRequest 'https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.11/apache-maven-3.9.11-bin.zip' -OutFile $zip
        Expand-Archive $zip $toolsDir -Force
    }
}
foreach ($app in @('config-server','patient-service')) {
    & $mavenPath -f (Join-Path $root "$app\pom.xml") package
    if ($LASTEXITCODE -ne 0) { throw "Build failed: $app" }
}