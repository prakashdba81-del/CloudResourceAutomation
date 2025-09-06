# Deployment Guide

## 🚀 Quick Deployment Steps

### 1. Azure Service Principal Setup

Run the setup script to create Azure Service Principal:

**Windows (PowerShell):**
```powershell
.\scripts\setup-azure-sp.ps1
```

**Linux/Mac (Bash):**
```bash
chmod +x scripts/setup-azure-sp.sh
./scripts/setup-azure-sp.sh
```

### 2. Configure GitHub Secrets

1. Go to your GitHub repository
2. Navigate to **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret** and add each secret:

| Secret Name | Value | Description |
|-------------|-------|-------------|
| `AZURE_CLIENT_ID` | From setup script | Service Principal Client ID |
| `AZURE_CLIENT_SECRET` | From setup script | Service Principal Secret |
| `AZURE_TENANT_ID` | From setup script | Azure Tenant ID |
| `AZURE_SUBSCRIPTION_ID` | From setup script | Azure Subscription ID |
| `SSH_PUBLIC_KEY` | From setup script | SSH Public Key for VM access |
| `EMAIL_USERNAME` | your-email@gmail.com | Email for sending notifications |
| `EMAIL_PASSWORD` | your-app-password | Email app password |
| `DEVELOPMENT_EMAIL` | dev-team@company.com | Email to receive notifications |

### 3. Push to GitHub

```bash
# Add remote repository
git remote add origin <your-github-repo-url>

# Push to GitHub
git push -u origin develop
git push -u origin main
```

### 4. Trigger Deployment

The deployment will automatically trigger when you:
- Push commits to the `develop` branch
- Create a pull request to `develop` or `main`

## 📧 Email Setup

### Gmail Configuration

1. Enable 2-Factor Authentication on your Gmail account
2. Generate an App Password:
   - Go to Google Account settings
   - Security → 2-Step Verification → App passwords
   - Generate password for "Mail"
   - Use this password as `EMAIL_PASSWORD` secret

### Other Email Providers

Update the SMTP settings in `.github/workflows/azure-terraform.yml`:

```yaml
server_address: smtp.your-provider.com
server_port: 587  # or 465 for SSL
```

## 🔍 Monitoring Deployment

1. **GitHub Actions**: Check the Actions tab in your repository
2. **Azure Portal**: Monitor resource creation in the Azure portal
3. **Email Notifications**: Check your configured email for deployment status

## 🛠️ Troubleshooting

### Common Issues

1. **"Authentication failed"**
   - Verify Service Principal credentials
   - Check if Service Principal has Contributor role

2. **"Resource group not found"**
   - Ensure the resource group name is correct
   - Check Azure subscription permissions

3. **"Email sending failed"**
   - Verify email credentials
   - For Gmail, ensure App Password is used
   - Check if 2FA is enabled

4. **"SSH connection failed"**
   - Verify SSH public key is correct
   - Check VM is running and accessible
   - Verify Network Security Group rules

### Debug Commands

```bash
# Check Terraform configuration
terraform validate

# Test Azure login
az login
az account show

# Test email sending (manual)
# Use the same SMTP settings as in the workflow
```

## 📋 Pre-deployment Checklist

- [ ] Azure CLI installed and logged in
- [ ] Service Principal created with Contributor role
- [ ] GitHub repository created
- [ ] All GitHub secrets configured
- [ ] SSH key pair generated
- [ ] Email credentials configured
- [ ] Terraform configuration validated
- [ ] Resource group exists or will be created

## 🎯 Post-deployment Verification

- [ ] VM is created and running
- [ ] Public IP is accessible
- [ ] SSH connection works
- [ ] Email notification received
- [ ] All resources properly tagged
- [ ] Resource group contains expected resources

## 🔄 Continuous Deployment

Once set up, the pipeline will:
1. **On push to `develop`**: Deploy infrastructure
2. **On push to `main`**: Plan only (no deployment)
3. **On PR**: Plan only (validation)

The system will automatically send email notifications for all deployments.
