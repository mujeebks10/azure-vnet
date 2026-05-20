# terraform {
#   backend "azurerm" {
#     resource_group_name  = "AZURE-RG-STAGING"
#     storage_account_name = "mydemostoragestaging"
#     container_name       = "tfstate"
#     key                  = "staging-network.tfstate"
#   }
# }

terraform {
  backend "azurerm" {
    resource_group_name  = "AZURE-TF-STATE-RG-STAGE"
    storage_account_name = "tfstagestatebackend"
    container_name       = "tfstate"
    key                  = "dev-network.tfstate"
  }
}