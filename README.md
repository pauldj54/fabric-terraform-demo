# fabric-terraform-demo

Terraform demo that provisions a **platform layer** (Azure resource group, Microsoft Fabric capacity, storage for Terraform state) and a **workload layer** (Fabric workspace + lakehouse) using **Entra ID (Azure CLI) auth** (no storage account keys).

## Prerequisites

- Terraform `>= 1.8` (per `required_version` in the stacks)
- Azure CLI (`az`) signed in to the target tenant/subscription
- PowerShell 7 (`pwsh`) (used by the platform stack to look up the Fabric capacity UUID)
- Permissions:
  - Ability to create/update resources in the target subscription (RG, Storage, Key Vault, Fabric capacity)
  - Permission to call Fabric APIs for capacities (to resolve the capacity UUID)

## Repo structure

- `platform/envs/shared`: creates shared Azure/Fabric foundations and hosts the remote Terraform state backend
- `workload/envs/dev`: creates Fabric items and reads platform outputs via `terraform_remote_state`

## Quick start

1) Authenticate

```powershell
az login
az account set --subscription <SUBSCRIPTION_ID>
```

2) Deploy the platform layer

- Configure variables in `platform/envs/shared/terraform.tfvars` (this repo ignores `*.tfvars` by default because they often contain secrets):

```hcl
subscription_id    = "<SUBSCRIPTION_ID>"
fabric_admin_email = "<YOUR_UPN_EMAIL>"  # e.g. admin@contoso.onmicrosoft.com
```

- Apply:

```powershell
cd platform/envs/shared
terraform init
terraform apply
```

This will:
- Provision the platform resources
- Create/ensure the backend storage container for state
- Grant the current Azure CLI identity `Storage Blob Data Contributor` on the state storage account (so keyless state access works)
- Output both:
  - `platform_fabric_capacity_id` (ARM resource id)
  - `platform_fabric_capacity_uuid` (GUID required by the Fabric provider)

3) Deploy the workload layer

```powershell
cd ../../workload/envs/dev
terraform init
terraform plan -out plan.tfplan
terraform apply plan.tfplan
```

The workload stack reads the platform outputs from remote state (using `use_azuread_auth = true`) and assigns the Fabric workspace to the capacity using the **UUID**.

## Notes

- **`.terraform.lock.hcl`** files are intended to be committed so provider versions stay consistent across machines/CI.
- If your organization disables storage shared key auth, this repo is designed to work with **Entra ID only** for Terraform state.
