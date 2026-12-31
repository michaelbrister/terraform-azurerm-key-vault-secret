provider "azurerm" {
  features {}
}

module "example" {
  source          = "../.."
  key_vault_id    = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders-dev"
  name            = "orders-token"
  secret_value    = var.secret_value
  value_version   = 2
  expiration_date = "2028-01-01T00:00:00Z"
  content_type    = "text/plain"
  tags            = { Environment = "dev" }
}
