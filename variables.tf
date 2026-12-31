variable "key_vault_id" {
  description = "Existing Key Vault ARM resource ID."
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("(?i)^/subscriptions/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/resourceGroups/[^/]+/providers/Microsoft[.]KeyVault/vaults/[^/]+$", var.key_vault_id))
    error_message = "Supply a valid key_vault_id resource ID."
  }
}

variable "name" {
  description = "Key Vault object name."
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^[a-zA-Z0-9-]{1,127}$", var.name))
    error_message = "Use 1-127 letters, digits or hyphens."
  }
}

variable "tags" {
  description = "Object tags."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "expiration_date" {
  description = "UTC expiration timestamp. Use RFC3339."
  type        = string
  nullable    = false
  validation {
    condition     = can(timecmp(var.expiration_date, var.expiration_date))
    error_message = "Use an RFC3339 expiration timestamp."
  }
}

variable "not_before_date" {
  description = "Optional UTC start of validity."
  type        = string
  default     = null
  validation {
    condition     = var.not_before_date == null ? true : try(var.expiration_date == null ? can(timecmp(var.not_before_date, var.not_before_date)) : timecmp(var.not_before_date, var.expiration_date) < 0, false)
    error_message = "Supply an RFC3339 date before expiration."
  }
}

variable "content_type" {
  description = "Optional description of the secret format."
  type        = string
  default     = null
}

variable "value_version" {
  description = "Increase this counter on each secret rotation."
  type        = number
  nullable    = false
  validation {
    condition     = var.value_version >= 1 && floor(var.value_version) == var.value_version
    error_message = "Provide a positive whole rotation counter."
  }
}

variable "secret_value" {
  description = "Write-only secret payload supplied by the caller."
  type        = string
  nullable    = false
  sensitive   = true
  ephemeral   = true
  validation {
    condition     = length(var.secret_value) > 0
    error_message = "The secret must not be empty."
  }
}
