variable "key_name" {
  type        = string
  description = "Name of the B2 application key."
}

variable "bucket_name" {
  type        = string
  description = "Name of the bucket the key is restricted to."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "When set, the key can only access files whose names start with this prefix, e.g. \"games/\"."
}

variable "capabilities" {
  type        = set(string)
  description = "B2 capabilities granted to the key, e.g. [\"listFiles\", \"readFiles\"]."
}

variable "vault_mount" {
  type        = string
  default     = "platform"
  description = "Vault KV-v2 mount the key is written to."
}

variable "vault_secret_path" {
  type        = string
  description = "Secret path within vault_mount that this module owns entirely, e.g. \"game-previews\"."
}
