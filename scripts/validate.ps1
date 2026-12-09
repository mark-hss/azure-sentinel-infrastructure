[CmdletBinding()]
param(
  [ValidateSet('dev', 'test', 'prod')]
  [string[]]$Environment = @('dev', 'test', 'prod')
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$mainBicep = Join-Path $repoRoot 'infra/main.bicep'

Write-Host "Building $mainBicep"
az bicep build --file $mainBicep

foreach ($environmentName in $Environment) {
  $parameterFile = Join-Path $repoRoot "infra/parameters/$environmentName.bicepparam"
  Write-Host "Building parameters: $parameterFile"
  az bicep build-params --file $parameterFile
}

Write-Host 'Validation complete. No Azure deployment was performed.'
