output "platform_rg_name" {
    value = azurerm_resource_group.rg.name
    description = "The location of the platform resources"
}
output "platform_location" {
    value = azurerm_resource_group.rg.location
    description = "The location of the platform resources"
}
output "platform_sa_name_inique" {
    value = azapi_resource.sa.name
    description = "The name of the storage account"
}
output "platform_kv_name_unique" {
    value = azurerm_key_vault.kv.name
    description = "The name of the key vault"
}
output "platform_fabric_capacity_id" {
    value = azurerm_fabric_capacity.fabric.id
    description = "The ID of the Fabric capacity"   
}
output "platform_fabric_capacity_uuid" {
    value = data.external.fabric_capacity_uuid.result.id
    description = "The Fabric capacity UUID (as returned by the Fabric REST API)"
}
output "platform_fabric_capacity_name" {
    value = azurerm_fabric_capacity.fabric.name
    description = "The name of the Fabric capacity"
}
output "platform_state_container_name" {
    value = azapi_resource.state.name
    description = "The name of the state container"
}