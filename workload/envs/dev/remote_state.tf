data "terraform_remote_state" "platform" {
  backend = "azurerm"
  config = {
    resource_group_name  = "fabric-rg"
    storage_account_name = "fabricsax698"
    container_name       = "tfstate"
    key                  = "platform/terraform.tfstate"
    use_azuread_auth     = true
  }
}