resource "azapi_resource" "sa" {
  type      = "Microsoft.Storage/storageAccounts@2025-06-01"
  name      = local.sa_name_unique
  location  = azurerm_resource_group.rg.location
  parent_id = azurerm_resource_group.rg.id
  tags      = var.tags
  ignore_missing_property = true

  lifecycle {
    ignore_changes = [body]
  }

  body = {
    kind = "StorageV2"
    sku = {
      name = "Standard_LRS"
    }
    properties = {
      allowSharedKeyAccess     = false
      minimumTlsVersion        = "TLS1_2"
      supportsHttpsTrafficOnly = true
    }
  }
}

resource "azapi_resource" "state" {
  type      = "Microsoft.Storage/storageAccounts/blobServices/containers@2023-01-01"
  name      = var.state_container
  parent_id = "${azapi_resource.sa.id}/blobServices/default"

  body = {
    properties = {
      publicAccess = "None"
    }
  }
}