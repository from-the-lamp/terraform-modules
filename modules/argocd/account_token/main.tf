resource "argocd_account_token" "this" {
  account = var.account
}

removed {
  from = vault_kv_secret_v2.this

  lifecycle {
    destroy = false
  }
}

locals {
  payload_b64url = split(".", argocd_account_token.this.jwt)[1]
  payload_b64    = replace(replace(local.payload_b64url, "-", "+"), "_", "/")
  payload_padded = "${local.payload_b64}${substr("===", 0, (4 - length(local.payload_b64) % 4) % 4)}"
  claims         = jsondecode(base64decode(local.payload_padded))
}
