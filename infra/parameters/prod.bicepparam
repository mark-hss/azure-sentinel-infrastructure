using '../main.bicep'

param location = 'Australia East'
param environmentName = 'prod'
param resourceGroupName = 'rg-sentinel-prod-aue'
param workspaceName = 'log-sentinel-prod-aue'
param retentionInDays = 90
param dailyQuotaGb = -1
param publicNetworkAccessForIngestion = 'Enabled'
param publicNetworkAccessForQuery = 'Enabled'
param additionalTags = {
  costCenter: 'security'
  purpose: 'proof-of-concept'
}
