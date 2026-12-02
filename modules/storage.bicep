param storageName string
param location string = 'centralindia'          // hint: the resource group's location

@allowed([ 'Standard_LRS', 'Standard_GRS' ])
param skuName string = 'Standard_LRS'             // the cheaper one

resource stg 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  sku: {
    name: skuName
  }
  kind: 'StorageV2'
  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'             // type 'TLS' and let autocomplete help
    allowBlobPublicAccess: false
  }
}

output storageId string = stg.id
output blobEndpoint string = stg.properties.primaryEndpoints.blob
