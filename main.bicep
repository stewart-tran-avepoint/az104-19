param location string = resourceGroup().location
param vmCount int = 3
param baseVmName string = 'vmfleet-vm'
param adminUsername string
@secure()
param adminPassword string
param vmSize string = 'Standard_B1s'

module network './network.bicep' = {
  name: 'networkDeployment'
  params: {
    location: location
  }
}

@batchSize(1)
module vms './vm.bicep' = [for i in range(0, vmCount): {
  name: 'vmDeployment${i}'
  params: {
    location: location
    vmName: '${baseVmName}${i}'
    adminUsername: adminUsername
    adminPassword: adminPassword
    subnetId: network.outputs.subnetId
    vmSize: vmSize
  }
}]
