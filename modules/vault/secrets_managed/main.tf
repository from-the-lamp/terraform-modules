# Only read when merge is actually requested - for the non-merge (default)
# path this data source would be pure overhead, and would hard-fail plan
# for a brand-new secret_path that doesn't exist yet even though that case
# doesn't need merging at all.
data "vault_kv_secret_v2" "existing" {
  count = var.merge ? 1 : 0
  mount = var.path
  name  = var.secret_path
}

locals {
  existing_data = jsondecode(var.merge ? data.vault_kv_secret_v2.existing[0].data_json : "{}")

  merged_json_by_key = {
    for k in setunion(keys(local.existing_data), keys(var.data)) :
    k => (
      contains(keys(local.existing_data), k) && contains(keys(var.data), k)
      && can(keys(local.existing_data[k])) && can(keys(var.data[k]))
      ) ? jsonencode(merge(local.existing_data[k], var.data[k])) : (
      contains(keys(var.data), k) ? jsonencode(var.data[k]) : jsonencode(local.existing_data[k])
    )
  }

  merged_json = "{${join(",", [for k, v in local.merged_json_by_key : "${jsonencode(k)}:${v}"])}}"
}

resource "vault_kv_secret_v2" "template" {
  name      = var.secret_path
  mount     = var.path
  data_json = var.merge ? local.merged_json : jsonencode(var.data)
}
