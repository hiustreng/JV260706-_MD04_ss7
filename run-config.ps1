$ErrorActionPreference = 'Stop'
$env:CONFIG_REPO_URI = ([System.Uri]::new((Join-Path $PSScriptRoot 'config-repo'))).AbsoluteUri
& java -jar (Join-Path $PSScriptRoot 'config-server\target\config-server-1.0.0.jar')