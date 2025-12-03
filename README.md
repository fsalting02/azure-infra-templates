# Azure Infrastructure Templates

A collection of production-ready Azure infrastructure templates and samples demonstrating best practices for cloud architecture and Infrastructure as Code (IaC).

## 🏗️ Repository Structure

```
azure-infra-samples/
├── bicep/                  # Bicep templates
│   ├── networking/        # Virtual Networks, Subnets, NSGs
│   ├── compute/           # VMs, VM Scale Sets
│   ├── storage/           # Storage Accounts, Blob containers
│   ├── app-services/      # App Services, Functions (coming soon)
│   └── databases/         # SQL, CosmosDB (coming soon)
├── terraform/             # Terraform configurations
│   ├── networking/        # VNet, Subnets, NSGs (TF)
│   ├── compute/           # Virtual Machines (TF)
│   ├── storage/           # Storage Accounts (TF)
│   └── README.md          # Terraform-specific guide
├── .github/
│   └── workflows/         # CI/CD pipelines
│       ├── bicep-deploy.yml      # Bicep automation
│       └── terraform-deploy.yml  # Terraform automation
└── docs/                  # Additional documentation

```

## 🎯 Overview

This repository contains Infrastructure as Code (IaC) templates for deploying common Azure resources and architectures. Each template includes:
- Clean, well-documented code
- Best practice implementations
- Security configurations
- Cost optimization considerations
- Deployment instructions

## 🚀 Quick Start

### Prerequisites
- Azure CLI installed
- Azure subscription
- Appropriate permissions to create resources

### Deploying Templates

#### Using Bicep
```bash
# Login to Azure
az login

# Deploy a template
az deployment group create \
  --resource-group <your-rg> \
  --template-file ./bicep/networking/vnet-basic.bicep \
  --parameters ./bicep/networking/vnet-basic.parameters.json
```

#### Using Terraform
```bash
# Navigate to terraform directory
cd terraform/networking

# Copy and customize variables
cp terraform.tfvars.example terraform.tfvars

# Initialize Terraform
terraform init

# Plan deployment
terraform plan

# Apply configuration
terraform apply
```

## 📋 Available Templates

### Networking
- ✅ **Bicep**: Basic Virtual Network with Subnets
- ✅ **Terraform**: Virtual Network with Subnets and NSGs
- 🔜 Hub-Spoke Network Topology
- 🔜 Azure Firewall Setup
- 🔜 VPN Gateway Configuration

### Compute
- ✅ **Bicep**: Linux Virtual Machine with Managed Identity
- ✅ **Terraform**: Ubuntu VM with Auto-shutdown
- 🔜 Windows Virtual Machines
- 🔜 VM Scale Sets
- 🔜 Azure Bastion for secure access

### Storage
- ✅ **Bicep**: Storage Account with Blob Container
- ✅ **Terraform**: Storage Account with Security Features
- 🔜 File Shares
- 🔜 Lifecycle management policies

### Application Services
- 🔜 App Service Plans
- 🔜 Web Apps with deployment slots
- 🔜 Azure Functions
- 🔜 Container Instances

### Databases
- 🔜 Azure SQL Database
- 🔜 CosmosDB
- 🔜 PostgreSQL/MySQL

### Security & Identity
- 🔜 Key Vault with secrets and certificates
- 🔜 Managed Identities
- 🔜 Azure AD integration examples

**Legend**: ✅ Available | 🔜 Coming Soon

## 🔒 Security Best Practices

All templates implement:
- Principle of least privilege
- Network isolation where applicable
- Encryption at rest and in transit
- Managed identities over service principals
- Azure Policy compliance

## 💰 Cost Optimization

Templates include options for:
- Development/Test pricing tiers
- Auto-scaling configurations
- Resource tagging for cost tracking
- Shutdown schedules for non-production resources

## 📚 Documentation

Each template directory contains:
- `README.md` - Detailed explanation and usage
- Parameter files for different environments
- Architecture diagrams (where applicable)
- Cost estimates

## 🤝 Contributing

Feel free to open issues or submit pull requests for improvements or new templates.

## 📜 License

MIT License - feel free to use these templates in your projects.

## 👤 Author

**Frank** - Solutions & Cloud Architect
- Multi-cloud expertise: Azure, AWS, GCP
- Certifications: AZ-305, AZ-104, AI-102, GCP Cloud Architect, AWS Cloud Practitioner
- Specializations: Cloud Architecture, DevOps, Automation

## 📞 Connect

- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your Profile](https://linkedin.com/in/yourprofile)

---

⭐ If you find these templates helpful, please consider giving this repository a star!
