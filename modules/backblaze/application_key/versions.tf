terraform {
  required_version = ">= 1.5.0"
  required_providers {
    b2 = {
      source  = "Backblaze/b2"
      version = "0.15.0"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "4.6.0"
    }
  }
}
