variable "workspace_name" {
    type = string
    default = "ws-fabric-data-dev"
    description = "The name of the Fabric workspace"
}
variable "lakehouse_name" {
    type = string
    default = "lh-raw-data"
    description = "The name of the lakehouse"
}
variable "notebook_name" {
    type = string
    default = "nb_hello_world"
    description = "The location of the lakehouse"
}
variable "state_container" {
    type = string
    default = "tfstate"
}