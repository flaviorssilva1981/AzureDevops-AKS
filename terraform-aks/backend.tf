terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
    resource_group_name  = "tstate-rg-prd"
    storage_account_name = "tfstateaksstorage02"
    container_name       = "tfstate02"
    key                  = "aks.terraform.tfstate02"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}
