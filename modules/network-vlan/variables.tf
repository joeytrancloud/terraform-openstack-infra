variable "tenant_id" {
  description = "Project (tenant) ID that owns the network."
  type        = string
}

variable "network_name" {
  description = "Name of the VLAN network."
  type        = string
}

variable "network_description" {
  description = "Human-readable description of the network."
  type        = string
  default     = ""
}

variable "segmentation_id" {
  description = "802.1Q VLAN ID for the provider segment."
  type        = number
}

variable "subnet_name" {
  description = "Name of the subnet attached to the network."
  type        = string
}

variable "subnet_cidr" {
  description = "IPv4 CIDR of the subnet."
  type        = string
}

variable "allocation_pool_start" {
  description = "First address of the DHCP allocation pool."
  type        = string
}

variable "allocation_pool_end" {
  description = "Last address of the DHCP allocation pool."
  type        = string
}

variable "enable_dhcp" {
  description = "Whether DHCP is enabled on the subnet."
  type        = bool
  default     = true
}

variable "mtu" {
  description = "MTU of the network."
  type        = number
  default     = 1500
}

variable "network_type" {
  description = "Provider network type."
  type        = string
  default     = "vlan"
}

variable "physical_network" {
  description = "Name of the physical provider network to bind the segment to."
  type        = string
  default     = "physnet1"
}
