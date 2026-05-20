resource "azurerm_subnet" "subnets" {
  for_each = var.subnets

  name                 = "${local.name_prefix}-${each.key}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [each.value.address_prefix]
}

resource "azurerm_subnet_network_security_group_association" "assoc" {
  for_each = var.subnet_nsg_map

  subnet_id                 = azurerm_subnet.subnets[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.value].id
}

# Private subnet NAT association (enabled only when NAT is ON)
# resource "azurerm_subnet_nat_gateway_association" "nat_assoc" {
#   for_each = var.enable_nat_gateway ? {
#     private = "private"
#   } : {}

#   subnet_id      = azurerm_subnet.subnets["private"].id
#   nat_gateway_id = azurerm_nat_gateway.nat[0].id
# }