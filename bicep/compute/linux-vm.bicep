// Linux Virtual Machine with Managed Identity
// This template creates a basic Linux VM with security best practices

@description('Name of the Virtual Machine')
param vmName string = 'vm-linux-01'

@description('Location for all resources')
param location string = resourceGroup().location

@description('Size of the VM')
@allowed([
  'Standard_B1s'
  'Standard_B2s'
  'Standard_D2s_v3'
  'Standard_D4s_v3'
])
param vmSize string = 'Standard_B2s'

@description('Admin username for the VM')
param adminUsername string

@description('Type of authentication to use')
@allowed([
  'sshPublicKey'
  'password'
])
param authenticationType string = 'sshPublicKey'

@description('SSH Key or password for the Virtual Machine')
@secure()
param adminPasswordOrKey string

@description('Ubuntu OS version')
@allowed([
  '20.04-LTS'
  '22.04-LTS'
])
param ubuntuOSVersion string = '22.04-LTS'

@description('Existing Virtual Network name')
param vnetName string

@description('Existing subnet name')
param subnetName string

@description('Enable auto-shutdown')
param enableAutoShutdown bool = true

@description('Auto-shutdown time (24-hour format, e.g., 1900 for 7 PM)')
param autoShutdownTime string = '1900'

@description('Timezone for auto-shutdown')
param autoShutdownTimezone string = 'UTC'

@description('Tags to apply to resources')
param tags object = {
  Environment: 'Dev'
  Project: 'InfrastructureSamples'
  ManagedBy: 'Bicep'
}

// Variables
var nicName = '${vmName}-nic'
var osDiskName = '${vmName}-osdisk'
var publicIPName = '${vmName}-pip'
var nsgName = '${vmName}-nsg'
var linuxConfiguration = {
  disablePasswordAuthentication: true
  ssh: {
    publicKeys: [
      {
        path: '/home/${adminUsername}/.ssh/authorized_keys'
        keyData: adminPasswordOrKey
      }
    ]
  }
}

// Network Security Group
resource nsg 'Microsoft.Network/networkSecurityGroups@2023-05-01' = {
  name: nsgName
  location: location
  tags: tags
  properties: {
    securityRules: [
      {
        name: 'AllowSSH'
        properties: {
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '22'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          access: 'Allow'
          priority: 1000
          direction: 'Inbound'
        }
      }
    ]
  }
}

// Public IP Address
resource publicIP 'Microsoft.Network/publicIPAddresses@2023-05-01' = {
  name: publicIPName
  location: location
  tags: tags
  sku: {
    name: 'Standard'
  }
  properties: {
    publicIPAllocationMethod: 'Static'
    publicIPAddressVersion: 'IPv4'
  }
}

// Reference existing VNet
resource vnet 'Microsoft.Network/virtualNetworks@2023-05-01' existing = {
  name: vnetName
}

// Reference existing subnet
resource subnet 'Microsoft.Network/virtualNetworks/subnets@2023-05-01' existing = {
  parent: vnet
  name: subnetName
}

// Network Interface
resource nic 'Microsoft.Network/networkInterfaces@2023-05-01' = {
  name: nicName
  location: location
  tags: tags
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          subnet: {
            id: subnet.id
          }
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: {
            id: publicIP.id
          }
        }
      }
    ]
    networkSecurityGroup: {
      id: nsg.id
    }
  }
}

// Virtual Machine
resource vm 'Microsoft.Compute/virtualMachines@2023-03-01' = {
  name: vmName
  location: location
  tags: tags
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    hardwareProfile: {
      vmSize: vmSize
    }
    osProfile: {
      computerName: vmName
      adminUsername: adminUsername
      adminPassword: authenticationType == 'password' ? adminPasswordOrKey : null
      linuxConfiguration: authenticationType == 'sshPublicKey' ? linuxConfiguration : null
    }
    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: '0001-com-ubuntu-server-jammy'
        sku: ubuntuOSVersion
        version: 'latest'
      }
      osDisk: {
        name: osDiskName
        createOption: 'FromImage'
        managedDisk: {
          storageAccountType: 'Premium_LRS'
        }
        deleteOption: 'Delete'
      }
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: nic.id
          properties: {
            deleteOption: 'Delete'
          }
        }
      ]
    }
    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
      }
    }
  }
}

// Auto-shutdown schedule
resource autoShutdown 'Microsoft.DevTestLab/schedules@2018-09-15' = if (enableAutoShutdown) {
  name: 'shutdown-computevm-${vmName}'
  location: location
  tags: tags
  properties: {
    status: 'Enabled'
    taskType: 'ComputeVmShutdownTask'
    dailyRecurrence: {
      time: autoShutdownTime
    }
    timeZoneId: autoShutdownTimezone
    targetResourceId: vm.id
    notificationSettings: {
      status: 'Disabled'
    }
  }
}

// Outputs
@description('Resource ID of the VM')
output vmId string = vm.id

@description('Public IP address of the VM')
output publicIP string = publicIP.properties.ipAddress

@description('Private IP address of the VM')
output privateIP string = nic.properties.ipConfigurations[0].properties.privateIPAddress

@description('SSH connection string')
output sshCommand string = 'ssh ${adminUsername}@${publicIP.properties.ipAddress}'

@description('Managed Identity Principal ID')
output principalId string = vm.identity.principalId
