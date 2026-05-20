terraform {
  backend "azurerm" {
    resource_group_name  = "AZURE-TF-STATE-RG-DEV"
    storage_account_name = "tfdevstatebackend"
    container_name       = "tfstate"
    key                  = "dev-network.tfstate"
  }
}