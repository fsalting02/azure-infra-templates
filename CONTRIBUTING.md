# Contributing to Azure Infrastructure Samples

Thank you for your interest in contributing to this project! This document provides guidelines for contributing infrastructure templates and samples.

## 📋 Getting Started

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/new-template`
3. Make your changes
4. Test your templates
5. Submit a pull request

## 🎯 Contribution Guidelines

### Template Standards

All templates must follow these standards:

#### Code Quality
- Use clear, descriptive names for resources
- Include comprehensive comments
- Follow Azure naming conventions
- Use parameters for configurable values
- Implement proper error handling

#### Security
- No hardcoded credentials
- Use managed identities when possible
- Enable encryption by default
- Follow principle of least privilege
- Implement network security controls

#### Documentation
Each template must include:
- Clear description of what it creates
- List of resources deployed
- Architecture diagram (where applicable)
- Deployment instructions
- Parameter descriptions
- Cost estimates
- Security considerations

#### Testing
- Validate templates using Azure CLI or PowerShell
- Test deployment in a clean resource group
- Verify all outputs are correct
- Document any prerequisites

### File Structure

```
category/
├── README.md              # Category overview
├── template-name.bicep    # Main template
├── template-name.parameters.json  # Parameters
└── diagrams/              # Architecture diagrams (optional)
    └── architecture.png
```

### Naming Conventions

**Bicep Files:**
- Use kebab-case: `storage-account.bicep`
- Be descriptive: `linux-vm-with-monitoring.bicep`

**Parameters:**
- Use camelCase for parameter names
- Provide defaults where appropriate
- Use descriptive names

**Resources:**
- Follow Azure naming conventions
- Include resource type prefix (e.g., `vm-`, `vnet-`, `st-`)

## 🔍 Review Process

### Pull Request Checklist

- [ ] Template follows coding standards
- [ ] Documentation is complete
- [ ] Template has been tested
- [ ] No secrets or credentials included
- [ ] Security best practices implemented
- [ ] Cost considerations documented
- [ ] All checks pass in CI/CD pipeline

### Review Criteria

Reviewers will check:
1. **Functionality**: Does it work as intended?
2. **Security**: Are security best practices followed?
3. **Cost**: Are cost implications documented?
4. **Documentation**: Is it well-documented?
5. **Code Quality**: Is the code clean and maintainable?

## 📝 Template Categories

We accept templates in these categories:

- **Networking**: VNets, subnets, NSGs, firewalls, VPN
- **Compute**: VMs, scale sets, container instances
- **Storage**: Storage accounts, file shares, disks
- **Databases**: SQL, CosmosDB, PostgreSQL, MySQL
- **App Services**: Web apps, function apps, logic apps
- **Security**: Key Vault, managed identities, security center
- **Monitoring**: Log Analytics, Application Insights
- **Integration**: Service Bus, Event Grid, API Management

## 🐛 Reporting Issues

When reporting issues:

1. Use the issue template
2. Provide clear reproduction steps
3. Include template version
4. Share error messages
5. Describe expected vs actual behavior

## 💡 Suggesting Enhancements

We welcome suggestions! Please:

1. Check existing issues first
2. Clearly describe the enhancement
3. Explain the use case
4. Provide examples if possible

## 🎨 Style Guide

### Bicep Style

```bicep
// Good: Clear parameter with description
@description('Name of the Virtual Machine')
param vmName string

// Good: Sensible defaults
@description('VM size')
param vmSize string = 'Standard_B2s'

// Good: Constrained values
@allowed([
  'Standard_B1s'
  'Standard_B2s'
  'Standard_D2s_v3'
])
param vmSize string = 'Standard_B2s'
```

### Documentation Style

- Use clear, concise language
- Include code examples
- Add architecture diagrams for complex templates
- Provide troubleshooting tips
- List common use cases

## 🚀 Deployment Testing

Before submitting:

```bash
# Validate template
az deployment group validate \
  --resource-group test-rg \
  --template-file your-template.bicep

# Test deployment
az deployment group create \
  --resource-group test-rg \
  --template-file your-template.bicep \
  --parameters your-template.parameters.json

# Clean up
az group delete --name test-rg --yes --no-wait
```

## 📞 Questions?

- Open an issue for questions
- Tag with `question` label
- Be specific and provide context

## 📜 License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to Azure Infrastructure Samples! 🎉
