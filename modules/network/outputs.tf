output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "subnet_ids" {
  value = {
    for k, v in azurerm_subnet.subnets : k => v.id
  }
}

output "nsg_ids" {
  value = {
    for k, v in azurerm_network_security_group.nsg : k => v.id
  }
}

# output "nat_gateway_id" {
#   value = try(azurerm_nat_gateway.nat[0].id, null)
# }
