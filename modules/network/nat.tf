# =====================================================
# NAT GATEWAY (OPTIONAL - ENABLE WHEN REQUIRED)
# =====================================================

# resource "random_string" "suffix" {
#   length  = 5
#   special = false
#   upper   = false
# }

# resource "azurerm_public_ip" "nat" {
#   count               = var.enable_nat_gateway ? 1 : 0
#   name                = "${local.name_prefix}-nat-ip"
#   location            = var.location
#   resource_group_name = var.resource_group_name
#   allocation_method   = "Static"
#   sku                 = "Standard"
#
#   tags = local.tags
# }

# resource "azurerm_nat_gateway" "nat" {
#   count               = var.enable_nat_gateway ? 1 : 0
#   name                = "${local.name_prefix}-nat"
#   location            = var.location
#   resource_group_name = var.resource_group_name
#   sku_name            = "Standard"
#
#   tags = local.tags
# }

# resource "azurerm_nat_gateway_public_ip_association" "nat_assoc" {
#   count                = var.enable_nat_gateway ? 1 : 0
#   nat_gateway_id       = azurerm_nat_gateway.nat[0].id
#   public_ip_address_id = azurerm_public_ip.nat[0].id
# }