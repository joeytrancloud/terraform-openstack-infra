output "peering_network_id" {
  value = module.peering_vlan.network_id
}

output "gateway_external_vip" {
  value = module.gateway.external_vip
}

output "gateway_internal_vip" {
  value = module.gateway.internal_vip
}

output "gateway_instance_ids" {
  value = module.gateway.instance_ids
}
