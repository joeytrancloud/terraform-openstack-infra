# --- Image / flavor ---------------------------------------------------------

variable "image_name" {
  description = "Name of the VyOS Glance image."
  type        = string
}

variable "flavor_name" {
  description = "Compute flavor for each VyOS node."
  type        = string
}

variable "volume_size" {
  description = "Boot volume size in GB per node."
  type        = number
  default     = 10
}

variable "volume_type" {
  description = "Cinder volume type for the boot volumes."
  type        = string
}

variable "availability_zone" {
  description = "Availability zone to schedule both nodes in."
  type        = string
  default     = null
}

variable "security_groups" {
  description = "Security groups to attach to each node."
  type        = list(string)
  default     = ["default"]
}

# --- Node identity ----------------------------------------------------------

variable "node_names" {
  description = "Names of the two VyOS nodes, [primary, secondary]."
  type        = list(string)

  validation {
    condition     = length(var.node_names) == 2
    error_message = "Exactly two node names are required."
  }
}

variable "node_user_data" {
  description = "cloud-init user data per node, [primary, secondary]."
  type        = list(string)

  validation {
    condition     = length(var.node_user_data) == 2
    error_message = "Exactly two user_data documents are required."
  }
}

# --- Sync segment -----------------------------------------------------------

variable "sync_network_name" {
  description = "Name of the private VRRP/sync network."
  type        = string
  default     = "vyos-sync"
}

variable "sync_cidr" {
  description = "CIDR of the sync subnet."
  type        = string
  default     = "192.0.2.0/28"
}

variable "sync_node_ips" {
  description = "Sync-segment fixed IPs per node, [primary, secondary]."
  type        = list(string)
}

# --- External (peering) segment ---------------------------------------------

variable "external_network_id" {
  description = "ID of the upstream/peering network provided by the caller."
  type        = string
}

variable "external_subnet_id" {
  description = "ID of the subnet on the external network."
  type        = string
}

variable "external_node_ips" {
  description = "External-segment fixed IPs per node, [primary, secondary]."
  type        = list(string)
}

variable "external_vip" {
  description = "Virtual IP owned by the VRRP master on the external segment."
  type        = string
}

# --- Internal (peer-to-VPC) segment -----------------------------------------

variable "internal_network_name" {
  description = "Name of the internal transit network toward the VPC."
  type        = string
  default     = "vyos-internal"
}

variable "internal_cidr" {
  description = "CIDR of the internal transit subnet."
  type        = string
  default     = "169.254.1.0/24"
}

variable "internal_node_ips" {
  description = "Internal-segment fixed IPs per node, [primary, secondary]."
  type        = list(string)
}

variable "internal_vip" {
  description = "Virtual IP owned by the VRRP master on the internal segment."
  type        = string
}
