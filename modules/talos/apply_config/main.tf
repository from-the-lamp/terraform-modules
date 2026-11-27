resource "terraform_data" "apply_config" {
  for_each = var.nodes

  # A plain change to `input` only recomputes `output` in place and does not
  # replace the resource, so the create-time provisioner below would never
  # re-run on a second config change without this.
  #
  # machine_configuration is wrapped in sensitive() here, not on var.nodes
  # itself - var.nodes can't be marked sensitive at the variable level
  # because for_each (above) requires its keys to be known statically,
  # which OpenTofu refuses for a wholly sensitive map. This still redacts
  # the real cluster secrets baked into the rendered config from plan/apply
  # output, same end result as the single-node version of this module got
  # for free from its scalar `machine_configuration` variable being
  # sensitive.
  triggers_replace = {
    node                  = each.value.ip
    machine_configuration = sensitive(each.value.machine_configuration)
    mode                  = each.value.mode
  }

  input = {
    node                  = each.value.ip
    machine_configuration = sensitive(each.value.machine_configuration)
    mode                  = each.value.mode
  }

  provisioner "local-exec" {
    environment = {
      TALOS_CA       = var.client_configuration.ca_certificate
      TALOS_CRT      = var.client_configuration.client_certificate
      TALOS_KEY      = var.client_configuration.client_key
      MACHINE_CONFIG = each.value.machine_configuration
      MODE           = each.value.mode
      NODE           = each.value.ip
    }
    command = <<-EOT
      set -euo pipefail
      cfg=$(mktemp)
      mc=$(mktemp)
      trap 'rm -f "$cfg" "$mc"' EXIT
      # talos_machine_secrets.client_configuration is already base64-encoded
      # PEM (matching talosconfig's own on-disk format) — do not re-encode it.
      printf 'context: apply\ncontexts:\n  apply:\n    endpoints: ["%s"]\n    nodes: ["%s"]\n    ca: %s\n    crt: %s\n    key: %s\n' \
        "$NODE" "$NODE" "$TALOS_CA" "$TALOS_CRT" "$TALOS_KEY" >"$cfg"
      printf '%s' "$MACHINE_CONFIG" >"$mc"

      talosctl --talosconfig "$cfg" -n "$NODE" apply-config -f "$mc" --mode="$MODE"

      elapsed=0
      until talosctl --talosconfig "$cfg" -n "$NODE" service etcd 2>/dev/null | grep -q "HEALTH.*OK\|Health check successful"; do
        if [ $elapsed -ge 300 ]; then
          echo "etcd did not report healthy on $NODE within 300s after apply-config" >&2
          exit 1
        fi
        sleep 5
        elapsed=$((elapsed + 5))
      done
      echo "config applied to $NODE and etcd is healthy"
    EOT
  }
}
