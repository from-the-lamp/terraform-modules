variable "vault_mount" {
  type        = string
  default     = "platform"
  description = "Vault KV-v2 mount that holds the secret."
}

variable "vault_secret_path" {
  type        = string
  description = "Path of the existing secret within vault_mount to merge into."
}

variable "data" {
  type        = map(string)
  sensitive   = true
  description = "Properties to merge into the secret. Properties not listed here are kept as they are."
}
