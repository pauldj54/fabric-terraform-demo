$ErrorActionPreference = 'Stop'

# Terraform external data source contract:
# - reads a JSON object from stdin
# - writes a JSON object to stdout
# See: https://registry.terraform.io/providers/hashicorp/external/latest/docs/data-sources/external

$raw = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($raw)) {
  throw "Expected JSON query on stdin (e.g., { 'display_name': '...' })"
}

$query = $raw | ConvertFrom-Json
$displayName = $query.display_name

if ([string]::IsNullOrWhiteSpace($displayName)) {
  throw "Query field 'display_name' is required"
}

$token = az account get-access-token --resource "https://api.fabric.microsoft.com" --query accessToken -o tsv
if ([string]::IsNullOrWhiteSpace($token)) {
  throw "Failed to acquire Fabric API access token via Azure CLI"
}

$headers = @{ Authorization = "Bearer $token" }
$response = Invoke-RestMethod -Method Get -Uri "https://api.fabric.microsoft.com/v1/capacities" -Headers $headers

$match = $response.value | Where-Object { $_.displayName -eq $displayName } | Select-Object -First 1
if (-not $match) {
  throw "Fabric capacity not found in Fabric API: displayName='$displayName'"
}

@{ id = [string]$match.id } | ConvertTo-Json -Compress
