output "assignments" {
  description = "Map of project name to the resolved project ID and assignment ID."
  value = {
    for name in var.project_names : name => {
      project_id    = data.openstack_identity_project_v3.projects[name].id
      assignment_id = openstack_identity_role_assignment_v3.this[name].id
    }
  }
}

output "project_count" {
  description = "Number of projects the user was granted access to."
  value       = length(var.project_names)
}
