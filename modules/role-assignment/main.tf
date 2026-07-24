data "openstack_identity_role_v3" "role" {
  name = var.role_name
}

data "openstack_identity_project_v3" "projects" {
  for_each = toset(var.project_names)
  name     = each.value
}

resource "openstack_identity_role_assignment_v3" "this" {
  for_each = toset(var.project_names)

  user_id    = var.user_id
  project_id = data.openstack_identity_project_v3.projects[each.value].id
  role_id    = data.openstack_identity_role_v3.role.id
}
