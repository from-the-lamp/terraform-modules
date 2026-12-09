variable "account" {
  type        = string
  description = "ArgoCD local account name to mint the token for, e.g. \"argocd-mcp-reader\"."
}

variable "vault_mount" {
  type        = string
  default     = "platform"
  description = "Vault KV-v2 mount the token value is written to."
}

variable "vault_secret_path" {
  type        = string
  default     = "argocd"
  description = "Secret path within vault_mount."
}

variable "vault_property" {
  type        = string
  description = "Property name the token value is written under at vault_mount/vault_secret_path."
}
