resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "network" {
  source = "../../modules/network"

  environment         = "staging"
  vnet_name           = var.vnet_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  address_space = var.address_space
  subnets       = var.subnets

  nsgs           = var.nsgs
  subnet_nsg_map = var.subnet_nsg_map
  nsg_rules      = var.nsg_rules

  #enable_nat_gateway = var.enable_nat_gateway

  tags = var.tags
}