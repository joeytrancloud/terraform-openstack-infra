variable "cloud" {
  description = "clouds.yaml entry name to authenticate with."
  type        = string
}

variable "tenant_id" {
  description = "Project (tenant) ID that will own the peering VLAN."
  type        = string
}

variable "peering_vlan_id" {
  description = "802.1Q VLAN ID of the peering segment."
  type        = number
}

variable "peering_cidr" {
  description = "CIDR of the peering subnet."
  type        = string
}

variable "peering_pool_start" {
  description = "First address of the peering DHCP pool."
  type        = string
}

variable "peering_pool_end" {
  description = "Last address of the peering DHCP pool."
  type        = string
}

variable "external_node_ips" {
  description = "Peering-segment fixed IPs per node, [primary, secondary]."
  type        = list(string)
}

variable "external_vip" {
  description = "VRRP VIP on the peering segment."
  type        = string
}

variable "vyos_image_name" {
  description = "Name of the VyOS Glance image."
  type        = string
}

variable "vyos_flavor_name" {
  description = "Compute flavor for each VyOS node."
  type        = string
}

variable "volume_type" {
  description = "Cinder volume type for the boot volumes."
  type        = string
}
