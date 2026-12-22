param([ValidateSet('dev','prod')][string]$Profile = 'dev')
$ErrorActionPreference = 'Stop'
& java -jar (Join-Path $PSScriptRoot 'patient-service\target\patient-service-1.0.0.jar') "--spring.profiles.active=$Profile"