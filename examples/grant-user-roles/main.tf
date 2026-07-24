module "grant" {
  source = "../../modules/role-assignment"

  user_id       = var.user_id
  project_names = var.project_names
  role_name     = var.role_name
}
