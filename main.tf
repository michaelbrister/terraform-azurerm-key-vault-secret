resource "azurerm_key_vault_secret" "this" {
  name             = var.name
  key_vault_id     = var.key_vault_id
  tags             = var.tags
  value_wo         = var.secret_value
  value_wo_version = var.value_version
  content_type     = var.content_type
  expiration_date  = var.expiration_date
  not_before_date  = var.not_before_date
}
