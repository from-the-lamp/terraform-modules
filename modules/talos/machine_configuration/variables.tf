variable "cluster_name" {
  type        = string
  description = "The name of the Talos cluster."
}

variable "cluster_endpoint" {
  type        = string
  description = "The Kubernetes API endpoint clients and nodes use, e.g. https://<load-balancer-ip>:6443."
}

variable "machine_secrets" {
  type = object({
    certs = object({
      etcd = object({
        cert = string
        key  = string
      })
      k8s = object({
        cert = string
        key  = string
      })
      k8s_aggregator = object({
        cert = string
        key  = string
      })
      k8s_serviceaccount = object({
        key = string
      })
      os = object({
        cert = string
        key  = string
      })
    })
    cluster = object({
      id     = string
      secret = string
    })
    secrets = object({
      aescbc_encryption_secret    = string
      bootstrap_token             = string
      secretbox_encryption_secret = string
    })
    trustdinfo = object({
      token = string
    })
  })
  sensitive   = true
  description = "The machine_secrets object from the talos/secrets module."
}

variable "talos_version" {
  type        = string
  default     = null
  description = "The Talos version to render the machine configuration for."
}

variable "kubernetes_version" {
  type        = string
  default     = null
  description = "The Kubernetes version to install."
}

variable "nodes" {
  type = map(object({
    machine_type   = optional(string, "controlplane")
    config_patches = optional(list(string), [])
  }))
  description = "One machine configuration is rendered per map entry, keyed by a stable node name (e.g. hostname) - not a positional index, so adding/removing a node never reshuffles the others. cluster_name/cluster_endpoint/machine_secrets/talos_version/kubernetes_version are shared across every entry; machine_type and config_patches are per-node."
}
