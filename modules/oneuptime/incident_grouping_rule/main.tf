data "oneuptime_monitor" "match" {
  for_each = toset(var.monitor_names)
  name     = each.value
}

data "oneuptime_incident_severity" "match" {
  for_each = toset(var.incident_severity_names)
  name     = each.value
}

resource "oneuptime_incident_grouping_rule" "this" {
  name        = var.name
  description = var.description
  is_enabled  = var.is_enabled
  priority    = var.priority

  monitors            = [for m in data.oneuptime_monitor.match : m.id]
  incident_severities = [for s in data.oneuptime_incident_severity.match : s.id]

  group_by_incident_title = var.group_by_incident_title

  enable_time_window  = var.enable_time_window
  time_window_minutes = var.time_window_minutes

  enable_inactivity_timeout  = var.enable_inactivity_timeout
  inactivity_timeout_minutes = var.inactivity_timeout_minutes

  enable_resolve_delay  = var.enable_resolve_delay
  resolve_delay_minutes = var.resolve_delay_minutes

  enable_reopen_window  = var.enable_reopen_window
  reopen_window_minutes = var.reopen_window_minutes

  episode_title_template       = var.episode_title_template
  episode_description_template = var.episode_description_template
}
