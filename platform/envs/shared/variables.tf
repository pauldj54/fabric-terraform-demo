variable "rg_name" {
    type = string
    default = "fabric-rg"
    description = "resource group name"
}
variable "location" {
    type = string
    default = "West US 3"
    description = "Azure region for all resources"
}
variable "subscription_id" {
    type        = string
    description = "Azure subscription ID used by the AzureRM provider. Required for azurerm provider v4."
}
variable "sa_name" {
    type = string
    default = "fabricsa"
    description = "storage account name"
}
variable "state_container" {
    type = string
    default = "tfstate"
}
variable "kv_name" {
    type = string
    default = "kvfabricplatform"
}
variable "fabric_capacity_name" {
    type    = string
    default = "hashitalkcapacity"
    description = "Base name for the Fabric capacity (lowercase, alphanumeric, starts with letter)"
}
variable "fabric_capacity_sku" {
    type    = string
    default = "F2"
    description = "SKU for the Fabric capacity. F2 is the smallest"
}
variable "fabric_capacity_tier" {
    type    = string
    default = "Fabric"
    description = "Tier for the Fabric capacity."
}
variable "tags" {
    type    = map(string)
    default = {env="platform", owner="platform-team"}
}
variable "fabric_admin_email" {
    type        = string
    description = "The email address (UPN) of the Fabric Capacity administrator. Required when running as a user."
}