locals {
  random_suffix = random_string.suffix.result
  sa_name_unique = "${var.sa_name}${local.random_suffix}"
  kv_name_unique = "${var.kv_name}${local.random_suffix}"
  fabric_name_unique = "${var.fabric_capacity_name}${local.random_suffix}"
}