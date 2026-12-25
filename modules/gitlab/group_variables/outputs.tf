output "keys" {
  description = "Names of the CI/CD variables managed on the group."
  value       = keys(gitlab_group_variable.this)
}
