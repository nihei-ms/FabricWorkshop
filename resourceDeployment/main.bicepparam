using './main.bicep'

param containerName = 'default'
param folderPath = 'raw'

// Replace with the users who should administer the Fabric capacity.
param fabricAdminMembers = [
  'Fabric Admin email here'
]

param tags = {
  project: 'FabricActivationDayWorkshop'
  environment: 'workshop'
}
