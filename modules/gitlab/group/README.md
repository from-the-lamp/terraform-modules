<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_gitlab"></a> [gitlab](#requirement\_gitlab) | ~> 19.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_gitlab"></a> [gitlab](#provider\_gitlab) | ~> 19.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [gitlab_group.this](https://registry.terraform.io/providers/gitlabhq/gitlab/latest/docs/resources/group) | resource |
| [gitlab_group.parent](https://registry.terraform.io/providers/gitlabhq/gitlab/latest/docs/data-sources/group) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_description"></a> [description](#input\_description) | Subgroup description. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Subgroup name. | `string` | n/a | yes |
| <a name="input_parent_path"></a> [parent\_path](#input\_parent\_path) | Full path of the parent group this subgroup is created under (e.g. "from-the-lamp"). | `string` | n/a | yes |
| <a name="input_path"></a> [path](#input\_path) | Subgroup path (URL slug). Defaults to var.name. | `string` | `null` | no |
| <a name="input_visibility_level"></a> [visibility\_level](#input\_visibility\_level) | Subgroup visibility: private, internal, or public. | `string` | `"private"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_full_path"></a> [full\_path](#output\_full\_path) | Full path including parent groups (e.g. "from-the-lamp/game"). |
| <a name="output_id"></a> [id](#output\_id) | The subgroup's numeric ID. |
<!-- END_TF_DOCS -->