targetScope = 'resourceGroup'

@description('Azure region for all resources.')
param location string = resourceGroup().location

@description('Storage account name (3-24 lowercase letters and numbers).')
@minLength(3)
@maxLength(24)
param storageAccountName string = 'st${uniqueString(subscription().id, resourceGroup().id)}'

@description('Blob container name for workshop data.')
@minLength(3)
@maxLength(63)
param containerName string = 'default'

@description('Virtual folder path inside the blob container for uploaded workshop files.')
param folderPath string = 'raw'

@description('Fabric capacity name (3-63 lowercase letters and numbers, must start with a letter).')
@minLength(3)
@maxLength(63)
param fabricCapacityName string = 'fabric${uniqueString(resourceGroup().id)}'

@description('UPNs that will be set as Fabric capacity admins.')
@minLength(1)
param fabricAdminMembers array

@description('Principal ID (Object ID) of the user to assign Storage Blob Data Owner role on the storage account.')
param userPrincipalId string

@description('Optional resource tags.')
param tags object = {}

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  tags: tags
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
    allowBlobPublicAccess: true
    allowSharedKeyAccess: true
    minimumTlsVersion: 'TLS1_2'
    publicNetworkAccess: 'Enabled'
    supportsHttpsTrafficOnly: true
  }
}

resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: storageAccount
  name: 'default'
}

resource dataContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = {
  parent: blobService
  name: containerName
  properties: {
    publicAccess: 'None'
  }
}

resource fabricCapacity 'Microsoft.Fabric/capacities@2023-11-01' = {
  name: fabricCapacityName
  location: location
  tags: tags
  sku: {
    name: 'F4'
    tier: 'Fabric'
  }
  properties: {
    administration: {
      members: fabricAdminMembers
    }
  }
}

var storageBlobDataOwnerRoleId = 'ba92f5b4-2d11-453d-a403-e96b0029c9fe'

resource storageBlobDataOwnerRole 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  scope: storageAccount
  name: guid(storageAccount.id, userPrincipalId, storageBlobDataOwnerRoleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', storageBlobDataOwnerRoleId)
    principalId: userPrincipalId
    principalType: 'User'
  }
}

output storageAccountResourceId string = storageAccount.id
output storageAccountName string = storageAccount.name
output containerNameOut string = containerName
output folderPathOut string = folderPath
output fabricCapacityResourceId string = fabricCapacity.id
output fabricCapacityNameOut string = fabricCapacity.name
