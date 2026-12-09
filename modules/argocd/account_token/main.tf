resource "argocd_account_token" "this" {
  account = var.account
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
    { (var.vault_property) = argocd_account_token.this.jwt }
  ))
}
