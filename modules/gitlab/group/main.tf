data "gitlab_group" "parent" {
  full_path = var.parent_path
}

resource "gitlab_group" "this" {
  name             = var.name
  path             = coalesce(var.path, var.name)
  parent_id        = data.gitlab_group.parent.id
  description      = var.description
  visibility_level = var.visibility_level
}
