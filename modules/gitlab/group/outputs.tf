output "id" {
  description = "The subgroup's numeric ID."
  value       = gitlab_group.this.id
}

output "full_path" {
  description = "Full path including parent groups (e.g. \"from-the-lamp/game\")."
  value       = gitlab_group.this.full_path
}
