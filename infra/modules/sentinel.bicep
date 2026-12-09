targetScope = 'resourceGroup'

@description('The name of the Log Analytics workspace to onboard.')
param workspaceName string

@description('Whether the workspace uses customer-managed keys.')
param customerManagedKey bool = false

resource workspace 'Microsoft.OperationalInsights/workspaces@2025-02-01' existing = {
  name: workspaceName
}

resource sentinelOnboarding 'Microsoft.SecurityInsights/onboardingStates@2025-09-01' = {
  name: 'default'
  scope: workspace
  properties: {
    customerManagedKey: customerManagedKey
  }
}

@description('The resource ID of the Sentinel onboarding state.')
output onboardingStateId string = sentinelOnboarding.id
