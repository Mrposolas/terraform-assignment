terraform {
  required_providers {
     azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 2.89.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "d1a21497-c4f5-46a0-a56d-6df1e6f8d8c7"
}
  resource "azurerm_resource_group" "technova" {
  name     = "technova-rg"
  location = "Canada Central"
}
output "resource_group_name" {
  value       = azurerm_resource_group.technova.name 
}