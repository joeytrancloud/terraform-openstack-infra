variable "cloud" {
  description = "clouds.yaml entry name to authenticate with."
  type        = string
}

variable "user_id" {
  description = "ID of the user to grant access to."
  type        = string
}

variable "project_names" {
  description = "Projects to grant the user access to."
  type        = list(string)
}

variable "role_name" {
  description = "Role to assign."
  type        = string
  default     = "member"
}
