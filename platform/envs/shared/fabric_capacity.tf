resource "azurerm_fabric_capacity" "fabric" {
  name                = local.fabric_name_unique
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  sku {
    name = var.fabric_capacity_sku
    tier = var.fabric_capacity_tier
  }

  administration_members = [var.fabric_admin_email]

  tags = var.tags
}