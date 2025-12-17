resource "fabric_workspace" "ws" {
  display_name = var.workspace_name
  description = "Fabric workspace for development environment"
  capacity_id = local.fabric_capacity_uuid
  identity = {
    type = "SystemAssigned"
  }
}

# Lakehouse resource with enabled schemas
resource "fabric_lakehouse" "lakehouse" {
  display_name = "lh_bronze"
  description  = "bronze lakehouse for raw data with schemas enabled"
  workspace_id = fabric_workspace.ws.id

  configuration = {
    enable_schemas = true
  }
}

# Add a security group to the workspace admin role
resource "fabric_workspace_role_assignment" "ws_admin_role" {
  workspace_id = fabric_workspace.ws.id
  principal = {
    id   = "c21b3349-4851-4799-ae85-3e1f56268ca2"
    type = "Group"
  }
  role = "Admin"
}

# Add a users to the workspace viewer role
resource "fabric_workspace_role_assignment" "ws_viewer_role" {
  workspace_id = fabric_workspace.ws.id
  principal = {
    id   = "4ba9f5a1-5ae2-4184-ace6-0396bdafad08"
    type = "User"
  }
  role = "Viewer"
}