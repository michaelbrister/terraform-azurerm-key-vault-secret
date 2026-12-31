variables {
  key_vault_id    = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders-dev"
  name            = "orders-token"
  secret_value    = "synthetic-test-input"
  value_version   = 1
  expiration_date = "2028-01-01T00:00:00Z"
}
run "valid" {
  command = plan
}
run "reject_value_version" {
  command = plan
  variables { value_version = 0 }
  expect_failures = [var.value_version]
}
run "reject_not_before_date" {
  command = plan
  variables { not_before_date = "2029-01-01T00:00:00Z" }
  expect_failures = [var.not_before_date]
}
run "reject_name" {
  command = plan
  variables { name = "bad name" }
  expect_failures = [var.name]
}
