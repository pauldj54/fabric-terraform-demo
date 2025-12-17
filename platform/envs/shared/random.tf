resource "random_string" "suffix" {
  length  = 4
  special = false
  numeric = true
  lower = true
  upper   = false
}