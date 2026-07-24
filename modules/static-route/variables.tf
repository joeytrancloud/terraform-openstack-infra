variable "router_id" {
  description = "ID of the router to attach the interface and routes to."
  type        = string
}

variable "network_id" {
  description = "ID of the network the router port lives on."
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet the router port takes its fixed IP from."
  type        = string
}

variable "router_port_ip" {
  description = "Fixed IP address for the router port."
  type        = string
}

variable "next_hop" {
  description = "Next-hop address for the static routes."
  type        = string
}

variable "destination_cidrs" {
  description = "Destination CIDRs to route via next_hop."
  type        = list(string)
}

variable "port_name" {
  description = "Name of the router port."
  type        = string
  default     = "router-static-route-port"
}
