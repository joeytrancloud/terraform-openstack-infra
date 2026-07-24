variable "name" {
  description = "Name of the instance. Used as a prefix for the keypair and boot volume."
  type        = string
}

variable "image_name" {
  description = "Name of the Glance image to boot from."
  type        = string
}

variable "flavor_name" {
  description = "Name of the compute flavor."
  type        = string
}

variable "network_name" {
  description = "Name of the network to attach the primary NIC to."
  type        = string
}

variable "volume_size" {
  description = "Size of the boot volume in GB."
  type        = number
  default     = 40
}

variable "volume_type" {
  description = "Cinder volume type for the boot volume."
  type        = string
}

variable "availability_zone" {
  description = "Availability zone to schedule the instance in."
  type        = string
  default     = null
}

variable "security_groups" {
  description = "Security groups to attach to the instance."
  type        = list(string)
  default     = ["default"]
}

variable "public_key" {
  description = "SSH public key to inject. Set to null to skip keypair creation."
  type        = string
  default     = null
}

variable "user_data" {
  description = "cloud-init user data for first boot."
  type        = string
  default     = null
}
