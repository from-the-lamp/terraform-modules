variable "group" {
  type        = string
  description = "The ID or full path of the group the variables are created on (e.g. \"from-the-lamp/game\")."
}

variable "variables" {
  type        = map(string)
  description = "CI/CD variable name to the property within vault_mount/vault_secret_path holding its value."
}

variable "masked" {
  type        = bool
  default     = true
  description = "Whether the values are masked in job logs."
}

variable "protected" {
  type        = bool
  default     = false
  description = "Whether the variables are passed only to pipelines on protected branches and tags."
}

variable "vault_mount" {
  type        = string
  default     = "platform"
  description = "Vault KV-v2 mount the values are read from."
}

variable "vault_secret_path" {
  type        = string
  description = "Secret path within vault_mount holding the values, e.g. \"game-previews-ci\"."
}
