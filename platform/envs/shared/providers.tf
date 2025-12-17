# We strongly recommend using the required_providers block to set the Fabric Provider source and version being used
terraform {
  required_version = ">= 1.8, < 2.0"
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 4.14"
    }
    azapi = {
      source  = "Azure/azapi"
      version = "~> 2.0"
    }
    external = {
      source  = "hashicorp/external"
      version = "~> 2.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">=3.0"
    }
  }
}

# Configure the Hashicorp AzureRM Terraform Provider
provider "azurerm" {
  # Configuration options
  subscription_id = var.subscription_id
  features {}
}

provider "azapi" {}

data "azurerm_client_config" "current" {}