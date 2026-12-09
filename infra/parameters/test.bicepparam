using '../main.bicep'

param location = 'Australia East'
param environmentName = 'test'
param resourceGroupName = 'rg-sentinel-test-aue'
param workspaceName = 'log-sentinel-test-aue'
param retentionInDays = 30
param dailyQuotaGb = -1
param publicNetworkAccessForIngestion = 'Enabled'
param publicNetworkAccessForQuery = 'Enabled'
param additionalTags = {
  costCenter: 'security'
  purpose: 'proof-of-concept'
}
