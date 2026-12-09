using '../main.bicep'

param location = 'Australia East'
param environmentName = 'dev'
param resourceGroupName = 'rg-sentinel-dev-aue'
param workspaceName = 'log-sentinel-dev-aue'
param retentionInDays = 30
param dailyQuotaGb = -1
param publicNetworkAccessForIngestion = 'Enabled'
param publicNetworkAccessForQuery = 'Enabled'
param additionalTags = {
  costCenter: 'security'
  purpose: 'proof-of-concept'
}
