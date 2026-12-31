# Azure Key Vault secret

Requires Terraform 1.11 or later. Pass secret_value from an ephemeral sensitive variable or a compatible ephemeral resource. This module uses AzureRM value_wo and never outputs the payload. Supply the value again at apply and increment value_version whenever rotating it. Terraform cannot compare write-only contents. Protect state and avoid storing credentials in tags, descriptions or committed files. The caller needs Key Vault data-plane permissions, network connectivity and private DNS resolution for private vaults. Monitor access and audit events on the parent vault.

See [basic](examples/basic) and [complete](examples/complete) for usage. Replace sample IDs, dates and names before deployment. The caller configures AzureRM and the target subscription. Run `make check` for TFLint, Trivy, formatting, documentation drift, offline Terratests, mocked Terraform plans and example validation. Run `make docs` after interface changes. Tests never deploy resources.

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values. See [input declarations](examples/basic/variables.tf) for the caller variables.

```hcl
module "key_vault_secret" {
  source          = "../terraform-azurerm-key-vault-secret"
  key_vault_id    = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders-dev"
  name            = "orders-token"
  secret_value    = var.secret_value
  value_version   = 1
  expiration_date = "2028-01-01T00:00:00Z"
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.11.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_key_vault_secret.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/key_vault_secret) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_content_type"></a> [content\_type](#input\_content\_type) | Optional description of the secret format. | `string` | `null` | no |
| <a name="input_expiration_date"></a> [expiration\_date](#input\_expiration\_date) | UTC expiration timestamp. Use RFC3339. | `string` | n/a | yes |
| <a name="input_key_vault_id"></a> [key\_vault\_id](#input\_key\_vault\_id) | Existing Key Vault ARM resource ID. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Key Vault object name. | `string` | n/a | yes |
| <a name="input_not_before_date"></a> [not\_before\_date](#input\_not\_before\_date) | Optional UTC start of validity. | `string` | `null` | no |
| <a name="input_secret_value"></a> [secret\_value](#input\_secret\_value) | Write-only secret payload supplied by the caller. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Object tags. | `map(string)` | `{}` | no |
| <a name="input_value_version"></a> [value\_version](#input\_value\_version) | Increase this counter on each secret rotation. | `number` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Versioned Key Vault secret URL. |
| <a name="output_name"></a> [name](#output\_name) | Key Vault secret name. |
| <a name="output_resource_versionless_id"></a> [resource\_versionless\_id](#output\_resource\_versionless\_id) | Versionless ARM ID. |
| <a name="output_version"></a> [version](#output\_version) | Secret version. |
| <a name="output_versionless_id"></a> [versionless\_id](#output\_versionless\_id) | Versionless secret URI for references. |
<!-- END_TF_DOCS -->