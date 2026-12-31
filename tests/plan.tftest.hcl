mock_provider "azurerm" {}
variables {
  key_vault_id    = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders-dev"
  name            = "orders-token"
  secret_value    = "synthetic-test-input"
  value_version   = 1
  expiration_date = "2028-01-01T00:00:00Z"
}
run "defaults" {
  command = plan
  assert {
    condition     = azurerm_key_vault_secret.this.value_wo_version == 1 && azurerm_key_vault_secret.this.expiration_date == var.expiration_date
    error_message = "Unexpected defaults configuration."
  }
}
run "complete" {
  command = plan
  variables {
    value_version = 2
    content_type  = "text/plain"
    tags          = { Environment = "dev" }
  }
  assert {
    condition     = azurerm_key_vault_secret.this.value_wo_version == 2 && azurerm_key_vault_secret.this.content_type == "text/plain"
    error_message = "Unexpected complete configuration."
  }
}
