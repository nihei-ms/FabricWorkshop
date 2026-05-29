using './main.bicep'

param containerName = 'default'
param folderPath = 'raw'

// Replace with the users who should administer the Fabric capacity.
param fabricAdminMembers = [
  'admin@MngEnvMCAP279133.onmicrosoft.com'
]

param tags = {
  project: 'FabricActivationDayWorkshop'
  environment: 'workshop'
}
