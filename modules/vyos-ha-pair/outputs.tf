output "instance_ids" {
  description = "Map of node key to instance ID."
  value       = { for k, v in openstack_compute_instance_v2.vyos : k => v.id }
}

output "external_vip" {
  description = "Virtual IP on the external/peering segment."
  value       = openstack_networking_port_v2.vip_external.all_fixed_ips[0]
}

output "internal_vip" {
  description = "Virtual IP on the internal/transit segment."
  value       = openstack_networking_port_v2.vip_internal.all_fixed_ips[0]
}

output "sync_network_id" {
  description = "ID of the sync network."
  value       = openstack_networking_network_v2.sync.id
}

output "internal_network_id" {
  description = "ID of the internal transit network."
  value       = openstack_networking_network_v2.internal.id
}
