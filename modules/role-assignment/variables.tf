variable "user_id" {
  description = "ID of the user to grant the role to."
  type        = string
}

variable "project_names" {
  description = "List of project names to grant the user access to."
  type        = list(string)
}

variable "role_name" {
  description = "Role to assign (e.g. member, reader, admin)."
  type        = string
  default     = "member"
}
