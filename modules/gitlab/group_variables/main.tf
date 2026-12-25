data "vault_kv_secret_v2" "source" {
  mount = var.vault_mount
  name  = var.vault_secret_path
}

resource "gitlab_group_variable" "this" {
  for_each = var.variables

  group     = var.group
  key       = each.key
  value     = data.vault_kv_secret_v2.source.data[each.value]
  masked    = var.masked
  protected = var.protected
  raw       = true
}
