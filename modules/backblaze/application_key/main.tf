data "b2_bucket" "this" {
  bucket_name = var.bucket_name
}

resource "b2_application_key" "this" {
  key_name     = var.key_name
  capabilities = var.capabilities
  bucket_ids   = [data.b2_bucket.this.bucket_id]
  name_prefix  = var.name_prefix
}

resource "vault_kv_secret_v2" "this" {
  mount = var.vault_mount
  name  = var.vault_secret_path
  data_json = jsonencode({
    access_key_id     = b2_application_key.this.application_key_id
    secret_access_key = b2_application_key.this.application_key
  })
}
