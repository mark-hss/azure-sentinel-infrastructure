targetScope = 'resourceGroup'

@description('The Log Analytics workspace name.')
@minLength(4)
@maxLength(63)
param workspaceName string

@description('The Azure region for the workspace.')
param location string

@description('The workspace data retention period in days.')
@minValue(30)
@maxValue(730)
param retentionInDays int = 30

@description('The workspace daily ingestion quota in GB. Use -1 for no limit.')
param dailyQuotaGb int = -1

@description('Public network access for data ingestion.')
@allowed([
  'Enabled'
  'Disabled'
])
param publicNetworkAccessForIngestion string = 'Enabled'

@description('Public network access for workspace queries.')
@allowed([
  'Enabled'
  'Disabled'
])
param publicNetworkAccessForQuery string = 'Enabled'

@description('Tags applied to the workspace.')
param tags object

resource workspace 'Microsoft.OperationalInsights/workspaces@2025-02-01' = {
  name: workspaceName
  location: location
  tags: tags
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: retentionInDays
    workspaceCapping: {
      dailyQuotaGb: dailyQuotaGb
    }
    publicNetworkAccessForIngestion: publicNetworkAccessForIngestion
    publicNetworkAccessForQuery: publicNetworkAccessForQuery
    features: {
      disableLocalAuth: true
      enableLogAccessUsingOnlyResourcePermissions: true
    }
  }
}

@description('The resource ID of the Log Analytics workspace.')
output workspaceId string = workspace.id

@description('The name of the Log Analytics workspace.')
output workspaceName string = workspace.name
