output "issued_at" {
  value = argocd_account_token.this.issued_at
}

output "jwt" {
  value     = argocd_account_token.this.jwt
  sensitive = true
}

output "tokens_json" {
  value = jsonencode([
    {
      id  = local.claims.jti
      iat = local.claims.iat
    }
  ])
  sensitive   = true
  description = "Value for argocd-secret's accounts.<account>.tokens: the ID and issue time of the minted token."
}
