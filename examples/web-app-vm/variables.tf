variable "cloud" {
  description = "clouds.yaml entry name to authenticate with."
  type        = string
}

variable "tenant_id" {
  description = "Project (tenant) ID that will own the network."
  type        = string
}

variable "segmentation_id" {
  description = "VLAN ID for the web network."
  type        = number
}

variable "image_name" {
  description = "Glance image to boot the web server from."
  type        = string
}

variable "flavor_name" {
  description = "Compute flavor for the web server."
  type        = string
}

variable "volume_type" {
  description = "Cinder volume type for the boot volume."
  type        = string
}

variable "public_key" {
  description = "SSH public key to inject into the instance."
  type        = string
}
