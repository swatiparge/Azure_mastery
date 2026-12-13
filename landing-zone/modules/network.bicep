// Hub-and-spoke network (same IP plan as Day 4). VNets and peerings have no hourly cost.
param location string
param tags object

var vnets = [
  { name: 'vnet-hub', prefix: '10.100.0.0/16', subnets: [
      { name: 'AzureFirewallSubnet', prefix: '10.100.0.0/26' }
      { name: 'AzureBastionSubnet', prefix: '10.100.1.0/26' }
      { name: 'GatewaySubnet', prefix: '10.100.2.0/27' }
    ] }
  { name: 'vnet-spoke1', prefix: '10.101.0.0/16', subnets: [
      { name: 'snet-app', prefix: '10.101.1.0/24' }
    ] }
  { name: 'vnet-spoke2', prefix: '10.102.0.0/16', subnets: [
      { name: 'snet-app', prefix: '10.102.1.0/24' }
    ] }
]

resource vnet 'Microsoft.Network/virtualNetworks@2024-05-01' = [for v in vnets: {
  name: v.name
  location: location
  tags: tags
  properties: {
    addressSpace: { addressPrefixes: [ v.prefix ] }
    subnets: [for s in v.subnets: {
      name: s.name
      properties: { addressPrefix: s.prefix }
    }]
  }
}]

// Peer each spoke (index 1 and 2) with the hub (index 0), both directions.
resource hubToSpoke 'Microsoft.Network/virtualNetworks/virtualNetworkPeerings@2024-05-01' = [for i in range(1, 2): {
  parent: vnet[0]
  name: 'hub-to-${vnets[i].name}'
  properties: {
    remoteVirtualNetwork: { id: vnet[i].id }
    allowForwardedTraffic: true
  }
}]

resource spokeToHub 'Microsoft.Network/virtualNetworks/virtualNetworkPeerings@2024-05-01' = [for i in range(1, 2): {
  parent: vnet[i]
  name: '${vnets[i].name}-to-hub'
  properties: {
    remoteVirtualNetwork: { id: vnet[0].id }
    allowForwardedTraffic: true
  }
}]

output hubVnetId string = vnet[0].id
