data "vault_kv_secret_v2" "existing" {
  mount = var.vault_mount
  name  = var.vault_secret_path
}

resource "vault_generic_endpoint" "merged" {
  path           = "${var.vault_mount}/data/${var.vault_secret_path}"
  disable_read   = true
  disable_delete = true
  data_json = jsonencode({
    data = merge(
      jsondecode(data.vault_kv_secret_v2.existing.data_json),
      var.data,
    )
  })
}
