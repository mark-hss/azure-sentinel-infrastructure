targetScope = 'subscription'

@description('The name of the resource group.')
@minLength(1)
@maxLength(90)
param resourceGroupName string

@description('The Azure region for the resource group and resources.')
param location string

@description('Tags applied to the resource group.')
param tags object

resource resourceGroup 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: resourceGroupName
  location: location
  tags: tags
}

@description('The resource ID of the created resource group.')
output resourceGroupId string = resourceGroup.id
