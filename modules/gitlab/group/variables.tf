variable "parent_path" {
  type        = string
  description = "Full path of the parent group this subgroup is created under (e.g. \"from-the-lamp\")."
}

variable "name" {
  type        = string
  description = "Subgroup name."
}

variable "path" {
  type        = string
  default     = null
  description = "Subgroup path (URL slug). Defaults to var.name."
}

variable "description" {
  type        = string
  default     = null
  description = "Subgroup description."
}

variable "visibility_level" {
  type        = string
  default     = "private"
  description = "Subgroup visibility: private, internal, or public."
}
