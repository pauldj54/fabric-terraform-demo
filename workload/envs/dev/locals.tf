locals {
  platform_rg_name = data.terraform_remote_state.platform.outputs.platform_rg_name
  platform_location = data.terraform_remote_state.platform.outputs.platform_location
  fabric_capacity_uuid = data.terraform_remote_state.platform.outputs.platform_fabric_capacity_uuid
}