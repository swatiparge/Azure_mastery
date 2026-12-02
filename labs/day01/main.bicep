param env string = 'dev'

module storage '../../modules/storage.bicep' = {          // path to the module, relative to THIS file
  name: 'storage-deploy'
  params: {
    storageName: 'st${env}${uniqueString(resourceGroup().id)}'
  }
}

output storageId string = storage.outputs.storageId
