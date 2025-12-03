# Terraform Templates

This directory contains Terraform configurations for deploying Azure infrastructure. These templates mirror the Bicep templates and demonstrate multi-IaC expertise.

## 📁 Directory Structure

```
terraform/
├── networking/          # Virtual Networks, Subnets, NSGs
│   ├── main.tf
│   └── terraform.tfvars.example
├── storage/            # Storage Accounts, Blob containers
│   ├── main.tf
│   └── terraform.tfvars.example
└── compute/            # Virtual Machines
    ├── main.tf
    └── terraform.tfvars.example
```

## 🚀 Quick Start

### Prerequisites

1. **Install Terraform**:
   ```bash
   # macOS
   brew install terraform
   
   # Windows (using Chocolatey)
   choco install terraform
   
   # Linux
   wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
   echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
   sudo apt update && sudo apt install terraform
   ```

2. **Install Azure CLI**:
   ```bash
   # macOS
   brew install azure-cli
   
   # Windows
   # Download from https://aka.ms/installazurecliwindows
   
   # Linux
   curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
   ```

3. **Authenticate with Azure**:
   ```bash
   az login
   ```

### Basic Usage

1. **Navigate to a template directory**:
   ```bash
   cd terraform/networking
   ```

2. **Copy and customize variables**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your values
   ```

3. **Initialize Terraform**:
   ```bash
   terraform init
   ```

4. **Plan the deployment**:
   ```bash
   terraform plan
   ```

5. **Apply the configuration**:
   ```bash
   terraform apply
   ```

6. **View outputs**:
   ```bash
   terraform output
   ```

7. **Destroy resources** (when done):
   ```bash
   terraform destroy
   ```

## 📋 Available Templates

### 1. Networking (`networking/`)

Creates a Virtual Network with two subnets and Network Security Groups.

**Resources:**
- Virtual Network (VNet)
- 2 Subnets (Web and App tiers)
- 2 Network Security Groups
- NSG associations

**Usage:**
```bash
cd networking
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars
terraform init
terraform plan
terraform apply
```

**Key Features:**
- Network segmentation
- Security rules for HTTP/HTTPS
- Isolated app tier
- Customizable address spaces

### 2. Storage (`storage/`)

Creates an Azure Storage Account with blob container and security best practices.

**Resources:**
- Storage Account
- Blob Container
- Delete retention policies
- Versioning enabled

**Usage:**
```bash
cd storage
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars (ensure globally unique storage name)
terraform init
terraform plan
terraform apply
```

**Key Features:**
- HTTPS only
- TLS 1.2 minimum
- Blob versioning
- Soft delete protection
- Private container access

### 3. Compute (`compute/`)

Creates a Linux Virtual Machine with managed identity and auto-shutdown.

**Resources:**
- Linux VM (Ubuntu)
- Public IP address
- Network Interface
- Network Security Group
- Auto-shutdown schedule
- System-assigned managed identity

**Usage:**
```bash
cd compute
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars (add your SSH public key)
terraform init
terraform plan
terraform apply
```

**Key Features:**
- SSH key authentication
- Managed identity
- Auto-shutdown for cost savings
- Boot diagnostics
- Premium SSD storage

## 🔐 Best Practices

### State Management

For production use, configure remote state backend:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstate"
    container_name       = "tfstate"
    key                  = "networking.terraform.tfstate"
  }
}
```

### Variables Management

1. **Never commit `terraform.tfvars`** - it's in `.gitignore`
2. **Use environment variables** for sensitive data:
   ```bash
   export TF_VAR_admin_password="SecurePassword123!"
   ```
3. **Use Azure Key Vault** for secrets in production

### Workspace Usage

Use Terraform workspaces for multiple environments:

```bash
# Create workspaces
terraform workspace new dev
terraform workspace new staging
terraform workspace new prod

# Switch between workspaces
terraform workspace select dev

# List workspaces
terraform workspace list
```

## 🧪 Testing & Validation

### Pre-deployment Validation

```bash
# Format code
terraform fmt -recursive

# Validate configuration
terraform validate

# Security scan
terraform plan -out=tfplan
tfsec .

# Cost estimation (with Infracost)
infracost breakdown --path .
```

### Post-deployment Verification

```bash
# Check outputs
terraform output

# Show current state
terraform show

# List all resources
terraform state list

# Verify in Azure
az resource list --resource-group <rg-name> --output table
```

## 📊 Comparison: Terraform vs Bicep

| Feature | Terraform | Bicep |
|---------|-----------|-------|
| **Syntax** | HCL (declarative) | Bicep (declarative) |
| **Cloud Support** | Multi-cloud | Azure only |
| **State Management** | Required | Managed by Azure |
| **Module Registry** | Public + Private | Template Specs |
| **Learning Curve** | Moderate | Easy (if familiar with ARM) |
| **Ecosystem** | Large, mature | Growing, Azure-native |

**When to use Terraform:**
- Multi-cloud deployments
- Existing Terraform infrastructure
- Need for extensive provider ecosystem
- Team familiar with HCL

**When to use Bicep:**
- Azure-only deployments
- Simpler state management
- Better ARM template compatibility
- Native Azure integration

## 🔄 Migration Between IaC Tools

### Bicep to Terraform

While there's no direct converter, the logical flow is similar:
1. Identify resources in Bicep
2. Find equivalent Terraform resources
3. Map parameters to variables
4. Recreate dependencies

### Import Existing Resources

```bash
# Import existing Azure resources
terraform import azurerm_virtual_network.main /subscriptions/{subscription-id}/resourceGroups/{rg}/providers/Microsoft.Network/virtualNetworks/{vnet-name}
```

## 🛠️ Troubleshooting

### Common Issues

**Issue**: `terraform init` fails
```bash
# Solution: Clear cache
rm -rf .terraform .terraform.lock.hcl
terraform init
```

**Issue**: State lock errors
```bash
# Solution: Force unlock (use carefully!)
terraform force-unlock <lock-id>
```

**Issue**: Provider version conflicts
```bash
# Solution: Upgrade providers
terraform init -upgrade
```

**Issue**: Authentication errors
```bash
# Solution: Re-authenticate
az login
az account set --subscription <subscription-id>
```

## 📚 Additional Resources

- [Terraform Azure Provider Docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)
- [Azure Terraform Quickstarts](https://github.com/Azure/terraform-azurerm-examples)
- [Terraform Registry](https://registry.terraform.io/)

## 💡 Tips

1. **Use `terraform plan` frequently** - catch issues before applying
2. **Tag all resources** - helps with cost tracking and organization
3. **Use modules** for reusable components
4. **Version pin providers** - ensures consistent deployments
5. **Document dependencies** - makes troubleshooting easier

## 🤝 Contributing

See the main [CONTRIBUTING.md](../CONTRIBUTING.md) for guidelines on contributing Terraform templates.

---

**Happy Terraforming! 🚀**
