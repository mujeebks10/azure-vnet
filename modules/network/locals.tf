locals {
  name_prefix = "${var.environment}-${var.vnet_name}"

  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}