# VM Fleet Commander

This project deploys a fleet of Azure Virtual Machines using Bicep templates.

## Architecture

- `resourceGroup.bicep`: Creates the resource group.
- `network.bicep`: Deploys Virtual Network, Subnet, and Network Security Group.
- `vm.bicep`: Deploys a single Virtual Machine with NIC.
- `main.bicep`: Orchestrates the deployment, deploying network and multiple VMs via loops.

## Prerequisites

- Azure CLI installed with Bicep support.
- Azure subscription.

## Deployment

1. Deploy the resource group:

   ```bash
   az deployment sub create --location eastasia --template-file resourceGroup.bicep --parameters rg.parameters.json
   ```

2. Deploy the network and VMs:

   ```bash
   az deployment group create --resource-group vmfleet-rg --template-file main.bicep --parameters main.parameters.json
   ```

   This deploys the virtual network, subnet, NSG, and the specified number of VMs.

## Parameters

- `vmCount`: Number of VMs to deploy (default: 3)
- `baseVmName`: Base name for VMs (default: vmfleet-vm)
- `adminUsername`: Admin username for VMs
- `adminPassword`: Admin password for VMs
- `vmSize`: VM size (default: Standard_B1s)

## Cleanup

To avoid costs, delete the resource group:

```bash
az group delete --name vmfleet-rg --yes
```