#!/bin/bash

# Azure Service Principal Setup Script
# This script helps create an Azure Service Principal for GitHub Actions

set -e

echo "🔧 Azure Service Principal Setup for GitHub Actions"
echo "=================================================="

# Check if Azure CLI is installed
if ! command -v az &> /dev/null; then
    echo "❌ Azure CLI is not installed. Please install it first:"
    echo "   https://docs.microsoft.com/en-us/cli/azure/install-azure-cli"
    exit 1
fi

# Check if user is logged in
if ! az account show &> /dev/null; then
    echo "🔐 Please log in to Azure CLI first:"
    az login
fi

# Get subscription information
SUBSCRIPTION_ID=$(az account show --query id -o tsv)
SUBSCRIPTION_NAME=$(az account show --query name -o tsv)
TENANT_ID=$(az account show --query tenantId -o tsv)

echo "📋 Current Azure Account Information:"
echo "   Subscription ID: $SUBSCRIPTION_ID"
echo "   Subscription Name: $SUBSCRIPTION_NAME"
echo "   Tenant ID: $TENANT_ID"
echo ""

# Prompt for Service Principal details
read -p "Enter Service Principal name (e.g., github-actions-terraform): " SP_NAME
read -p "Enter Resource Group name for role assignment: " RG_NAME

# Create Service Principal
echo "🔨 Creating Service Principal..."
SP_OUTPUT=$(az ad sp create-for-rbac --name "$SP_NAME" --role Contributor --scopes "/subscriptions/$SUBSCRIPTION_ID" --output json)

# Extract values
CLIENT_ID=$(echo $SP_OUTPUT | jq -r '.appId')
CLIENT_SECRET=$(echo $SP_OUTPUT | jq -r '.password')

echo ""
echo "✅ Service Principal created successfully!"
echo ""
echo "📋 GitHub Secrets Configuration:"
echo "================================"
echo "Add these secrets to your GitHub repository (Settings → Secrets and variables → Actions):"
echo ""
echo "AZURE_CLIENT_ID = $CLIENT_ID"
echo "AZURE_CLIENT_SECRET = $CLIENT_SECRET"
echo "AZURE_TENANT_ID = $TENANT_ID"
echo "AZURE_SUBSCRIPTION_ID = $SUBSCRIPTION_ID"
echo ""
echo "⚠️  IMPORTANT: Save the CLIENT_SECRET value now - it won't be shown again!"
echo ""

# Create SSH key if it doesn't exist
SSH_KEY_PATH="$HOME/.ssh/id_rsa.pub"
if [ ! -f "$SSH_KEY_PATH" ]; then
    echo "🔑 SSH key not found. Generating new SSH key pair..."
    ssh-keygen -t rsa -b 4096 -f "$HOME/.ssh/id_rsa" -N ""
    echo "✅ SSH key generated at $SSH_KEY_PATH"
fi

echo "🔑 SSH Public Key (add as SSH_PUBLIC_KEY secret):"
echo "=================================================="
cat "$SSH_KEY_PATH"
echo ""

echo "📧 Email Configuration:"
echo "======================"
echo "For email notifications, you'll also need to add:"
echo "EMAIL_USERNAME = your-email@gmail.com"
echo "EMAIL_PASSWORD = your-app-password (for Gmail, use App Password)"
echo "DEVELOPMENT_EMAIL = dev-team@company.com"
echo ""

echo "🎉 Setup complete! Your GitHub Actions should now be able to deploy to Azure."
