// Basic Virtual Network with Subnets
// This template creates a VNet with two subnets and associated NSGs

@description('Name of the Virtual Network')
param vnetName string = 'vnet-main'

@description('Address space for the Virtual Network')
param addressPrefix string = '10.0.0.0/16'

@description('Location for all resources')
param location string = resourceGroup().location

@description('Name of the first subnet')
param subnet1Name string = 'subnet-web'

@description('Address prefix for the first subnet')
param subnet1Prefix string = '10.0.1.0/24'

@description('Name of the second subnet')
param subnet2Name string = 'subnet-app'

@description('Address prefix for the second subnet')
param subnet2Prefix string = '10.0.2.0/24'

@description('Tags to apply to resources')
param tags object = {
  Environment: 'Dev'
  Project: 'InfrastructureSamples'
  ManagedBy: 'Bicep'
}

// Network Security Group for Web Subnet
resource nsgWeb 'Microsoft.Network/networkSecurityGroups@2023-05-01' = {
  name: 'nsg-${subnet1Name}'
  location: location
  tags: tags
  properties: {
    securityRules: [
      {
        name: 'AllowHTTPS'
        properties: {
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '443'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          access: 'Allow'
          priority: 100
          direction: 'Inbound'
        }
      }
      {
        name: 'AllowHTTP'
        properties: {
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '80'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          access: 'Allow'
          priority: 110
          direction: 'Inbound'
        }
      }
    ]
  }
}

// Network Security Group for App Subnet
resource nsgApp 'Microsoft.Network/networkSecurityGroups@2023-05-01' = {
  name: 'nsg-${subnet2Name}'
  location: location
  tags: tags
  properties: {
    securityRules: [
      {
        name: 'AllowWebSubnet'
        properties: {
          protocol: '*'
          sourcePortRange: '*'
          destinationPortRange: '*'
          sourceAddressPrefix: subnet1Prefix
          destinationAddressPrefix: '*'
          access: 'Allow'
          priority: 100
          direction: 'Inbound'
        }
      }
      {
        name: 'DenyAllInbound'
        properties: {
          protocol: '*'
          sourcePortRange: '*'
          destinationPortRange: '*'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          access: 'Deny'
          priority: 4096
          direction: 'Inbound'
        }
      }
    ]
  }
}

// Virtual Network
resource vnet 'Microsoft.Network/virtualNetworks@2023-05-01' = {
  name: vnetName
  location: location
  tags: tags
  properties: {
    addressSpace: {
      addressPrefixes: [
        addressPrefix
      ]
    }
    subnets: [
      {
        name: subnet1Name
        properties: {
          addressPrefix: subnet1Prefix
          networkSecurityGroup: {
            id: nsgWeb.id
          }
        }
      }
      {
        name: subnet2Name
        properties: {
          addressPrefix: subnet2Prefix
          networkSecurityGroup: {
            id: nsgApp.id
          }
        }
      }
    ]
  }
}

// Outputs
@description('Resource ID of the Virtual Network')
output vnetId string = vnet.id

@description('Name of the Virtual Network')
output vnetName string = vnet.name

@description('Resource ID of the Web Subnet')
output subnet1Id string = vnet.properties.subnets[0].id

@description('Resource ID of the App Subnet')
output subnet2Id string = vnet.properties.subnets[1].id
