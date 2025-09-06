variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "rg-terraform-vm"
}

variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "The environment (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "terraform-azure-vm"
}

variable "vm_name" {
  description = "The name of the virtual machine"
  type        = string
  default     = "vm-terraform"
}

variable "vm_size" {
  description = "The size of the virtual machine"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "The admin username for the virtual machine"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "The SSH public key for the virtual machine"
  type        = string
  sensitive   = true
}
