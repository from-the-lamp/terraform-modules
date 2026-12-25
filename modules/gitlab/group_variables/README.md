<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_gitlab"></a> [gitlab](#requirement\_gitlab) | ~> 19.0 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | 4.6.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_gitlab"></a> [gitlab](#provider\_gitlab) | ~> 19.0 |
| <a name="provider_vault"></a> [vault](#provider\_vault) | 4.6.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [gitlab_group_variable.this](https://registry.terraform.io/providers/gitlabhq/gitlab/latest/docs/resources/group_variable) | resource |
| [vault_kv_secret_v2.source](https://registry.terraform.io/providers/hashicorp/vault/4.6.0/docs/data-sources/kv_secret_v2) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_group"></a> [group](#input\_group) | The ID or full path of the group the variables are created on (e.g. "from-the-lamp/game"). | `string` | n/a | yes |
| <a name="input_masked"></a> [masked](#input\_masked) | Whether the values are masked in job logs. | `bool` | `true` | no |
| <a name="input_protected"></a> [protected](#input\_protected) | Whether the variables are passed only to pipelines on protected branches and tags. | `bool` | `false` | no |
| <a name="input_variables"></a> [variables](#input\_variables) | CI/CD variable name to the property within vault\_mount/vault\_secret\_path holding its value. | `map(string)` | n/a | yes |
| <a name="input_vault_mount"></a> [vault\_mount](#input\_vault\_mount) | Vault KV-v2 mount the values are read from. | `string` | `"platform"` | no |
| <a name="input_vault_secret_path"></a> [vault\_secret\_path](#input\_vault\_secret\_path) | Secret path within vault\_mount holding the values, e.g. "game-previews-ci". | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_keys"></a> [keys](#output\_keys) | Names of the CI/CD variables managed on the group. |
<!-- END_TF_DOCS -->