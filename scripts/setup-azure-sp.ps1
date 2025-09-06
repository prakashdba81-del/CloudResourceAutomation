# Azure Service Principal Setup Script for Windows PowerShell
# This script helps create an Azure Service Principal for GitHub Actions

Write-Host "🔧 Azure Service Principal Setup for GitHub Actions" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green

# Check if Azure CLI is installed
try {
    $azVersion = az version --output json | ConvertFrom-Json
    Write-Host "✅ Azure CLI found: $($azVersion.'azure-cli')" -ForegroundColor Green
} catch {
    Write-Host "❌ Azure CLI is not installed. Please install it first:" -ForegroundColor Red
    Write-Host "   https://docs.microsoft.com/en-us/cli/azure/install-azure-cli" -ForegroundColor Yellow
    exit 1
}

# Check if user is logged in
try {
    $account = az account show --output json | ConvertFrom-Json
    $subscriptionId = $account.id
    $subscriptionName = $account.name
    $tenantId = $account.tenantId
    
    Write-Host "📋 Current Azure Account Information:" -ForegroundColor Cyan
    Write-Host "   Subscription ID: $subscriptionId" -ForegroundColor White
    Write-Host "   Subscription Name: $subscriptionName" -ForegroundColor White
    Write-Host "   Tenant ID: $tenantId" -ForegroundColor White
    Write-Host ""
} catch {
    Write-Host "🔐 Please log in to Azure CLI first:" -ForegroundColor Yellow
    az login
    $account = az account show --output json | ConvertFrom-Json
    $subscriptionId = $account.id
    $subscriptionName = $account.name
    $tenantId = $account.tenantId
}

# Prompt for Service Principal details
$spName = Read-Host "Enter Service Principal name (e.g., github-actions-terraform)"
$rgName = Read-Host "Enter Resource Group name for role assignment"

# Create Service Principal
Write-Host "🔨 Creating Service Principal..." -ForegroundColor Yellow
$spOutput = az ad sp create-for-rbac --name $spName --role Contributor --scopes "/subscriptions/$subscriptionId" --output json | ConvertFrom-Json

$clientId = $spOutput.appId
$clientSecret = $spOutput.password

Write-Host ""
Write-Host "✅ Service Principal created successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 GitHub Secrets Configuration:" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host "Add these secrets to your GitHub repository (Settings → Secrets and variables → Actions):" -ForegroundColor White
Write-Host ""
Write-Host "AZURE_CLIENT_ID = $clientId" -ForegroundColor Yellow
Write-Host "AZURE_CLIENT_SECRET = $clientSecret" -ForegroundColor Yellow
Write-Host "AZURE_TENANT_ID = $tenantId" -ForegroundColor Yellow
Write-Host "AZURE_SUBSCRIPTION_ID = $subscriptionId" -ForegroundColor Yellow
Write-Host ""
Write-Host "⚠️  IMPORTANT: Save the CLIENT_SECRET value now - it won't be shown again!" -ForegroundColor Red
Write-Host ""

# Check for SSH key
$sshKeyPath = "$env:USERPROFILE\.ssh\id_rsa.pub"
if (-not (Test-Path $sshKeyPath)) {
    Write-Host "🔑 SSH key not found. Generating new SSH key pair..." -ForegroundColor Yellow
    ssh-keygen -t rsa -b 4096 -f "$env:USERPROFILE\.ssh\id_rsa" -N '""'
    Write-Host "✅ SSH key generated at $sshKeyPath" -ForegroundColor Green
}

Write-Host "🔑 SSH Public Key (add as SSH_PUBLIC_KEY secret):" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Get-Content $sshKeyPath
Write-Host ""

Write-Host "📧 Email Configuration:" -ForegroundColor Cyan
Write-Host "======================" -ForegroundColor Cyan
Write-Host "For email notifications, you'll also need to add:" -ForegroundColor White
Write-Host "EMAIL_USERNAME = your-email@gmail.com" -ForegroundColor Yellow
Write-Host "EMAIL_PASSWORD = your-app-password (for Gmail, use App Password)" -ForegroundColor Yellow
Write-Host "DEVELOPMENT_EMAIL = dev-team@company.com" -ForegroundColor Yellow
Write-Host ""

Write-Host "🎉 Setup complete! Your GitHub Actions should now be able to deploy to Azure." -ForegroundColor Green
