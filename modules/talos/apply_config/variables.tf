variable "client_configuration" {
  type = object({
    ca_certificate     = string
    client_certificate = string
    client_key         = string
  })
  sensitive   = true
  description = "The client PKI material from the talos/secrets module, shared by every node."
}

variable "nodes" {
  type = map(object({
    ip                     = string
    machine_configuration  = string
    mode                   = optional(string, "auto")
  }))
  # Deliberately NOT sensitive at the variable level - for_each requires its
  # keys to be known statically, which OpenTofu refuses for a wholly
  # sensitive map. Each entry's machine_configuration (real cluster secrets
  # - PKI material baked in by talos/machine_configuration) is instead
  # wrapped in sensitive() at the point of use in main.tf, same redaction
  # effect without blocking for_each.
  description = "One apply-config run per map entry, keyed by the same stable node name used in talos/machine_configuration. ip is the node's address, machine_configuration its full rendered YAML (from talos/machine_configuration's output map). mode is talosctl apply-config --mode - \"staged\" writes the config but defers activation to the next reboot, use for changes (e.g. network identity) that would otherwise cut the node off before it can confirm reachability."
}
