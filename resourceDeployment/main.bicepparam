using './main.bicep'

param containerName = 'default'
param folderPath = 'raw'

// Replace with the users who should administer the Fabric capacity.
param fabricAdminMembers = [
  ''
]

// Replace with your principal ID (Object ID in Azure AD).
// To find your Object ID: az ad user list --query "[?userPrincipalName=='<your-email>'].id" -o tsv
param userPrincipalId = ''

param tags = {
  project: 'FabricActivationDayWorkshop'
  environment: 'workshop'
}
