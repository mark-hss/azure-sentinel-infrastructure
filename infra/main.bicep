targetScope = 'subscription'

@description('The Azure region for all resources.')
param location string = 'Australia East'

@description('The environment name used in tags and naming.')
@allowed([
  'dev'
  'test'
  'prod'
])
param environmentName string

@description('The dedicated resource group name.')
@minLength(1)
@maxLength(90)
param resourceGroupName string

@description('The Log Analytics workspace name.')
@minLength(4)
@maxLength(63)
param workspaceName string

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

@description('Additional resource tags.')
param additionalTags object = {}

var commonTags = union(additionalTags, {
  environment: environmentName
  workload: 'microsoft-sentinel'
  managedBy: 'bicep'
})

module resourceGroupDeployment './modules/resource-group.bicep' = {
  name: 'deploy-resource-group'
  params: {
    resourceGroupName: resourceGroupName
    location: location
    tags: commonTags
  }
}

module logAnalytics './modules/log-analytics.bicep' = {
  name: 'deploy-log-analytics'
  scope: resourceGroup(resourceGroupName)
  params: {
    workspaceName: workspaceName
    location: location
    retentionInDays: retentionInDays
    dailyQuotaGb: dailyQuotaGb
    publicNetworkAccessForIngestion: publicNetworkAccessForIngestion
    publicNetworkAccessForQuery: publicNetworkAccessForQuery
    tags: commonTags
  }
}

module sentinel './modules/sentinel.bicep' = {
  name: 'enable-microsoft-sentinel'
  scope: resourceGroup(resourceGroupName)
  params: {
    workspaceName: workspaceName
    customerManagedKey: false
  }
  dependsOn: [
    logAnalytics
  ]
}

@description('The resource ID of the created resource group.')
output resourceGroupId string = resourceGroupDeployment.outputs.resourceGroupId

@description('The resource ID of the Log Analytics workspace.')
output workspaceId string = logAnalytics.outputs.workspaceId

@description('The resource ID of the Microsoft Sentinel onboarding state.')
output onboardingStateId string = sentinel.outputs.onboardingStateId
