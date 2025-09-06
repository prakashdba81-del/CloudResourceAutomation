# Azure VM Terraform Project with GitHub Actions

This project demonstrates a complete CI/CD pipeline for deploying Azure Virtual Machines using Terraform, with automated email notifications.

## 🏗️ Architecture

- **Infrastructure as Code**: Terraform scripts for Azure VM provisioning
- **CI/CD Pipeline**: GitHub Actions for automated deployment
- **Email Notifications**: Automated success/failure notifications to development team
- **Branch-based Deployment**: Deploys to Azure when pushing to `develop` branch

## 📋 Prerequisites

### Azure Setup
1. **Azure Subscription**: Active Azure subscription
2. **Service Principal**: Create an Azure Service Principal for authentication
3. **Resource Group**: Ensure you have permissions to create resources

### GitHub Setup
1. **Repository Secrets**: Configure the following secrets in your GitHub repository:
   - `AZURE_CLIENT_ID`: Service Principal Client ID
   - `AZURE_CLIENT_SECRET`: Service Principal Client Secret
   - `AZURE_TENANT_ID`: Azure Tenant ID
   - `AZURE_SUBSCRIPTION_ID`: Azure Subscription ID
   - `SSH_PUBLIC_KEY`: Your SSH public key for VM access
   - `EMAIL_USERNAME`: Email address for sending notifications
   - `EMAIL_PASSWORD`: Email app password (for Gmail, use App Password)
   - `DEVELOPMENT_EMAIL`: Email address to receive notifications

## 🚀 Quick Start

### 1. Clone and Setup
```bash
git clone <your-repo-url>
cd terraform-azure-vm
```

### 2. Configure Terraform Variables
```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values
```

### 3. Initialize Terraform
```bash
terraform init
```

### 4. Plan and Apply (Local)
```bash
terraform plan
terraform apply
```

## 🔧 Configuration

### Terraform Variables
Edit `terraform.tfvars` with your specific values:

```hcl
resource_group_name = "your-resource-group"
location           = "East US"
environment        = "dev"
project_name       = "your-project"
vm_name           = "your-vm"
vm_size           = "Standard_B1s"
admin_username    = "azureuser"
ssh_public_key    = "your-ssh-public-key"
```

### GitHub Secrets Configuration

1. Go to your GitHub repository
2. Navigate to Settings → Secrets and variables → Actions
3. Add the following secrets:

| Secret Name | Description | Example |
|-------------|-------------|---------|
| `AZURE_CLIENT_ID` | Azure Service Principal Client ID | `12345678-1234-1234-1234-123456789012` |
| `AZURE_CLIENT_SECRET` | Azure Service Principal Secret | `your-secret-value` |
| `AZURE_TENANT_ID` | Azure Tenant ID | `87654321-4321-4321-4321-210987654321` |
| `AZURE_SUBSCRIPTION_ID` | Azure Subscription ID | `11111111-2222-3333-4444-555555555555` |
| `SSH_PUBLIC_KEY` | SSH Public Key for VM access | `ssh-rsa AAAAB3NzaC1yc2E...` |
| `EMAIL_USERNAME` | Email for sending notifications | `your-email@gmail.com` |
| `EMAIL_PASSWORD` | Email app password | `your-app-password` |
| `DEVELOPMENT_EMAIL` | Email to receive notifications | `dev-team@company.com` |

## 🔄 CI/CD Pipeline

### Workflow Triggers
- **Push to `develop`**: Triggers full deployment (plan + apply)
- **Push to `main`**: Triggers plan only (for review)
- **Pull Requests**: Triggers plan only (for validation)

### Pipeline Stages

1. **Terraform Plan**
   - Validates Terraform configuration
   - Creates execution plan
   - Uploads plan as artifact

2. **Terraform Apply** (develop branch only)
   - Downloads plan artifact
   - Applies infrastructure changes
   - Sends email notification

3. **Email Notifications**
   - **Success**: VM details, connection info, deployment logs
   - **Failure**: Error details, troubleshooting links

## 📧 Email Notifications

The pipeline sends detailed email notifications including:
- Deployment status (Success/Failure)
- VM connection details
- Resource information
- Links to GitHub Actions logs

## 🏷️ Resource Tags

All Azure resources are tagged with:
- `Environment`: dev/staging/prod
- `Project`: Project name

## 🔐 Security

- SSH key authentication for VM access
- Service Principal authentication for Azure
- Sensitive variables stored as GitHub secrets
- Network Security Group with minimal required ports

## 📁 Project Structure

```
.
├── .github/
│   └── workflows/
│       └── azure-terraform.yml    # GitHub Actions workflow
├── main.tf                        # Main Terraform configuration
├── variables.tf                   # Variable definitions
├── outputs.tf                     # Output definitions
├── terraform.tfvars.example       # Example variables file
├── .gitignore                     # Git ignore rules
└── README.md                      # This file
```

## 🛠️ Troubleshooting

### Common Issues

1. **Authentication Errors**
   - Verify Service Principal credentials
   - Check Azure subscription permissions

2. **Terraform Plan Failures**
   - Validate Terraform syntax: `terraform validate`
   - Check variable values in `terraform.tfvars`

3. **Email Notifications Not Working**
   - Verify email credentials in GitHub secrets
   - For Gmail, use App Password instead of regular password

4. **VM Connection Issues**
   - Verify SSH public key is correct
   - Check Network Security Group rules
   - Ensure VM is running

### Useful Commands

```bash
# Validate Terraform configuration
terraform validate

# Format Terraform files
terraform fmt

# Show current state
terraform show

# Destroy resources
terraform destroy
```

## 📞 Support

For issues and questions:
1. Check the GitHub Actions logs
2. Review Terraform documentation
3. Check Azure portal for resource status

## 📄 License

This project is licensed under the MIT License.
