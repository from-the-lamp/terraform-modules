output "application_key_id" {
  description = "ID of the created application key."
  value       = b2_application_key.this.application_key_id
}

output "vault_secret_path" {
  description = "Secret path within the Vault mount holding access_key_id and secret_access_key."
  value       = vault_kv_secret_v2.this.name
}
