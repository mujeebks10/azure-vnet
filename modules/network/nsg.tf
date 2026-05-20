resource "azurerm_network_security_group" "nsg" {
  for_each            = var.nsgs
  name                = "${local.name_prefix}-${each.key}"
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = local.tags
}

resource "azurerm_network_security_rule" "rules" {
  for_each = var.nsg_rules

  name                        = each.key
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port
  destination_port_range      = each.value.dest_port
  source_address_prefix       = each.value.source
  destination_address_prefix  = each.value.destination

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_name].name
}