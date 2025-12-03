# Networking Templates

This directory contains Azure networking infrastructure templates using Bicep.

## Available Templates

### vnet-basic.bicep

Creates a basic Virtual Network with two subnets and associated Network Security Groups.

**Resources Created:**
- Virtual Network (VNet)
- 2 Subnets (Web tier and App tier)
- 2 Network Security Groups (NSGs)
- Security rules for traffic control

**Architecture:**
```
┌─────────────────────────────────────────┐
│         Virtual Network (10.0.0.0/16)   │
│                                         │
│  ┌──────────────────┐  ┌─────────────┐ │
│  │  Subnet-Web      │  │ Subnet-App  │ │
│  │  10.0.1.0/24     │  │ 10.0.2.0/24 │ │
│  │  ┌─────────┐     │  │ ┌─────────┐ │ │
│  │  │ NSG-Web │     │  │ │ NSG-App │ │ │
│  │  │ - HTTP  │     │  │ │ - Allow │ │ │
│  │  │ - HTTPS │     │  │ │   from  │ │ │
│  │  └─────────┘     │  │ │   Web   │ │ │
│  └──────────────────┘  │ └─────────┘ │ │
│                        └─────────────┘ │
└─────────────────────────────────────────┘
```

**Use Cases:**
- Basic web application infrastructure
- Multi-tier application networks
- Development/testing environments

#### Deployment

**Using Azure CLI:**
```bash
# Create a resource group
az group create --name rg-networking --location eastus

# Deploy the template
az deployment group create \
  --resource-group rg-networking \
  --template-file vnet-basic.bicep \
  --parameters vnet-basic.parameters.json
```

**Using PowerShell:**
```powershell
# Create a resource group
New-AzResourceGroup -Name rg-networking -Location eastus

# Deploy the template
New-AzResourceGroupDeployment `
  -ResourceGroupName rg-networking `
  -TemplateFile vnet-basic.bicep `
  -TemplateParameterFile vnet-basic.parameters.json
```

#### Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| vnetName | string | vnet-main | Name of the Virtual Network |
| addressPrefix | string | 10.0.0.0/16 | Address space for VNet |
| location | string | resourceGroup().location | Azure region |
| subnet1Name | string | subnet-web | Name of web subnet |
| subnet1Prefix | string | 10.0.1.0/24 | Address range for web subnet |
| subnet2Name | string | subnet-app | Name of app subnet |
| subnet2Prefix | string | 10.0.2.0/24 | Address range for app subnet |
| tags | object | See template | Resource tags |

#### Outputs

| Output | Type | Description |
|--------|------|-------------|
| vnetId | string | Resource ID of the VNet |
| vnetName | string | Name of the VNet |
| subnet1Id | string | Resource ID of web subnet |
| subnet2Id | string | Resource ID of app subnet |

#### Security Features

- **Network Segmentation**: Separate subnets for web and application tiers
- **NSG Rules**: 
  - Web subnet allows HTTP (80) and HTTPS (443) from internet
  - App subnet only allows traffic from web subnet
  - Default deny rule for all other inbound traffic
- **Least Privilege**: Each tier can only communicate as needed

#### Cost Considerations

- VNets are free in Azure
- NSGs are free
- Data transfer charges may apply for cross-region traffic
- Estimated monthly cost: **$0** (excluding data transfer)

#### Customization Tips

1. **Add More Subnets**: Add additional subnet blocks in the subnets array
2. **Modify Address Space**: Adjust addressPrefix for larger/smaller networks
3. **Custom NSG Rules**: Add or modify security rules based on your requirements
4. **Add DNS Settings**: Include custom DNS servers in VNet properties
5. **Enable DDoS Protection**: Add DDoS protection plan for production workloads

#### Next Steps

After deploying this VNet:
1. Deploy VMs or other resources into the subnets
2. Configure VNet peering if connecting to other VNets
3. Set up VPN Gateway for hybrid connectivity
4. Implement Azure Firewall for centralized security

#### Troubleshooting

**Common Issues:**
- **Address Space Conflicts**: Ensure your address space doesn't overlap with other VNets
- **NSG Rules**: Verify priority and direction of security rules
- **Quota Limits**: Check subscription limits for VNets and subnets

**Validation:**
```bash
# Verify VNet creation
az network vnet show --resource-group rg-networking --name vnet-production

# List subnets
az network vnet subnet list --resource-group rg-networking --vnet-name vnet-production

# Check NSG rules
az network nsg show --resource-group rg-networking --name nsg-subnet-web
```
