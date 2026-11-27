output "machine_configuration" {
  value     = { for name, cfg in data.talos_machine_configuration.template : name => cfg.machine_configuration }
  sensitive = true
}
