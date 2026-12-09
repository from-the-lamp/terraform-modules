output "signing_key" {
  value     = random_password.this.result
  sensitive = true
}
