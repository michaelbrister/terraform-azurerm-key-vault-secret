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
