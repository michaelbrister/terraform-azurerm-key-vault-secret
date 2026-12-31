output "id" {
  description = "Versioned Key Vault secret URL."
  value       = azurerm_key_vault_secret.this.id
}

output "versionless_id" {
  description = "Versionless secret URI for references."
  value       = azurerm_key_vault_secret.this.versionless_id
}

output "version" {
  description = "Secret version."
  value       = azurerm_key_vault_secret.this.version
}

output "resource_versionless_id" {
  description = "Versionless ARM ID."
  value       = azurerm_key_vault_secret.this.resource_versionless_id
}


output "name" {
  description = "Key Vault secret name."
  value       = azurerm_key_vault_secret.this.name
}
