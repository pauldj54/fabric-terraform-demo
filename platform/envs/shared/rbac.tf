resource "azurerm_role_assignment" "tfstate_blob_contributor" {
  scope                = azapi_resource.sa.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.current.object_id

  depends_on = [
    azapi_resource.sa,
  ]
}
