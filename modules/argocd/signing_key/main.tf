resource "random_password" "this" {
  length  = 32
  special = false
}

data "vault_kv_secret_v2" "existing" {
  mount = var.vault_mount
  name  = var.vault_secret_path
}

resource "vault_kv_secret_v2" "this" {
  mount = var.vault_mount
  name  = var.vault_secret_path
  data_json = jsonencode(merge(
    jsondecode(data.vault_kv_secret_v2.existing.data_json),
    { (var.vault_property) = random_password.this.result }
  ))
}
