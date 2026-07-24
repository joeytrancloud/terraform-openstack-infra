output "port_id" {
  description = "ID of the created router port."
  value       = openstack_networking_port_v2.router.id
}

output "route_destinations" {
  description = "Destination CIDRs configured on the router."
  value       = var.destination_cidrs
}
