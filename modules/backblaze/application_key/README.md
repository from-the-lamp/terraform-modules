<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_b2"></a> [b2](#requirement\_b2) | 0.15.0 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | 4.6.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_b2"></a> [b2](#provider\_b2) | 0.15.0 |
| <a name="provider_vault"></a> [vault](#provider\_vault) | 4.6.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [b2_application_key.this](https://registry.terraform.io/providers/Backblaze/b2/0.15.0/docs/resources/application_key) | resource |
| [vault_kv_secret_v2.this](https://registry.terraform.io/providers/hashicorp/vault/4.6.0/docs/resources/kv_secret_v2) | resource |
| [b2_bucket.this](https://registry.terraform.io/providers/Backblaze/b2/0.15.0/docs/data-sources/bucket) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | Name of the bucket the key is restricted to. | `string` | n/a | yes |
| <a name="input_capabilities"></a> [capabilities](#input\_capabilities) | B2 capabilities granted to the key, e.g. ["listFiles", "readFiles"]. | `set(string)` | n/a | yes |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Name of the B2 application key. | `string` | n/a | yes |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | When set, the key can only access files whose names start with this prefix, e.g. "games/". | `string` | `null` | no |
| <a name="input_vault_mount"></a> [vault\_mount](#input\_vault\_mount) | Vault KV-v2 mount the key is written to. | `string` | `"platform"` | no |
| <a name="input_vault_secret_path"></a> [vault\_secret\_path](#input\_vault\_secret\_path) | Secret path within vault\_mount that this module owns entirely, e.g. "game-previews". | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_application_key_id"></a> [application\_key\_id](#output\_application\_key\_id) | ID of the created application key. |
| <a name="output_vault_secret_path"></a> [vault\_secret\_path](#output\_vault\_secret\_path) | Secret path within the Vault mount holding access\_key\_id and secret\_access\_key. |
<!-- END_TF_DOCS -->