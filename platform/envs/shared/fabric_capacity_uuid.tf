data "external" "fabric_capacity_uuid" {
  depends_on = [azurerm_fabric_capacity.fabric]

  program = [
    "pwsh",
    "-NoProfile",
    "-NonInteractive",
    "-File",
    "${path.module}/scripts/get-fabric-capacity-uuid.ps1",
  ]

  query = {
    display_name = azurerm_fabric_capacity.fabric.name
  }
}
