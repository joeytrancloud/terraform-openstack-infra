variable "cloud" {
  description = "clouds.yaml entry name to authenticate with."
  type        = string
}

variable "tenant_id" {
  description = "Project (tenant) ID that will own the network."
  type        = string
}
