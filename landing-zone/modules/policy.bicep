// Built-in 'Allowed locations' policy, assigned to the resource group this module is deployed into.
param allowedLocations array = [
  'centralindia'
  'southindia'
]

resource allowedLocs 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'lz-allowed-locations'
  properties: {
    displayName: 'LZ: allowed locations (Central/South India)'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c'
    parameters: {
      listOfAllowedLocations: { value: allowedLocations }
    }
  }
}
