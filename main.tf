terraform {
  cloud {
    organization = "test21221"

    workspaces {
      name = "azure-storage-lab"
    }
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  subscription_id = var.subscription_id
  features {}
}

data "azurerm_resource_group" "existing" {
  name = "rg-azuser9290_mml.local-yni5Y"
}

resource "azurerm_storage_account" "lab" {
  name                     = var.storage_account_name
  resource_group_name      = data.azurerm_resource_group.existing.name
  location                 = "East US"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    Environment = "Training"
    Owner       = "DevOps Team"
    ManagedBy   = "HCP Terraform"
  }
}
