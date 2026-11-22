variable "name" {
  type        = string
  description = "Name of this incident grouping rule, shown in OneUptime."
}

variable "description" {
  type        = string
  default     = "Managed by Terraform"
  description = "Friendly description of what this rule groups."
}

variable "is_enabled" {
  type        = bool
  default     = true
  description = "A disabled rule never matches anything."
}

variable "priority" {
  type        = number
  default     = null
  description = "Where this rule sits among the project's incident grouping rules, lowest first. Null adds it to the end of the list."
}

variable "monitor_names" {
  type        = list(string)
  default     = []
  description = "Only group incidents from these monitors, looked up by name. Empty matches incidents from any monitor."
}

variable "incident_severity_names" {
  type        = list(string)
  default     = []
  description = "Only group incidents with these severities, looked up by name. Empty matches incidents of any severity."
}

variable "group_by_incident_title" {
  type        = bool
  default     = false
  description = "When true, incidents with different titles are grouped into separate episodes. When false, incidents of any title that otherwise match this rule can join the same episode."
}

variable "enable_time_window" {
  type        = bool
  default     = true
  description = "Group incidents only when they arrive within time_window_minutes of the last one. When false, every matching incident joins a single ongoing episode regardless of timing."
}

variable "time_window_minutes" {
  type        = number
  default     = 60
  description = "Rolling time window in minutes: an incident joins the episode if it arrives within this gap of the last incident in it."
}

variable "enable_inactivity_timeout" {
  type        = bool
  default     = false
  description = "Auto-resolve an episode after it has received no new incident for inactivity_timeout_minutes."
}

variable "inactivity_timeout_minutes" {
  type        = number
  default     = 60
  description = "Minutes of inactivity after which an open episode is auto-resolved, while enable_inactivity_timeout is true."
}

variable "enable_resolve_delay" {
  type        = bool
  default     = false
  description = "Wait resolve_delay_minutes after every incident in an episode has resolved before auto-resolving the episode, to absorb flapping."
}

variable "resolve_delay_minutes" {
  type        = number
  default     = 0
  description = "Grace period in minutes before auto-resolving an episode once every incident in it has resolved, while enable_resolve_delay is true."
}

variable "enable_reopen_window" {
  type        = bool
  default     = false
  description = "Reopen a recently resolved episode instead of opening a new one when a matching incident recurs within reopen_window_minutes."
}

variable "reopen_window_minutes" {
  type        = number
  default     = 0
  description = "Minutes after an episode resolves during which a recurring matching incident reopens it instead of opening a new episode, while enable_reopen_window is true."
}

variable "episode_title_template" {
  type        = string
  default     = ""
  description = "Template for episode titles. Supports placeholders like {{incidentSeverity}}, {{monitorName}}, {{incidentTitle}}, {{incidentDescription}}. Empty uses OneUptime's own default."
}

variable "episode_description_template" {
  type        = string
  default     = ""
  description = "Template for episode descriptions. Supports placeholders like {{incidentSeverity}}, {{monitorName}}, {{incidentTitle}}, {{incidentDescription}}. Empty uses OneUptime's own default."
}
