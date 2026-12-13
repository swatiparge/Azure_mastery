// Landing zone, Day 13. Deployed at SUBSCRIPTION scope (it creates the resource group itself).
targetScope = 'subscription'

param location string = 'centralindia'
param owner string = 'venkatesh'
param env string = 'lab'

// Your Day 2 policy requires these two tags on every resource group.
var tags = {
  owner: owner
  env: env
}

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-lz-network'
  location: location
  tags: tags
}

// Module 1: hub + 2 spokes + peerings, deployed INTO the resource group above.
module network 'modules/network.bicep' = {
  name: 'network'
  scope: rg
  params: {
    location: location
    tags: tags
  }
}

// Module 2: guardrail policy on the same resource group.
module policy 'modules/policy.bicep' = {
  name: 'policy'
  scope: rg
}

output hubVnetId string = network.outputs.hubVnetId
