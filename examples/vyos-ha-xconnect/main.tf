# End-to-end cross-connect: a peering VLAN plus an active/standby VyOS pair that
# bridges it to a tenant VPC. Composes the network-vlan and vyos-ha-pair modules.

module "peering_vlan" {
  source = "../../modules/network-vlan"

  tenant_id             = var.tenant_id
  network_name          = "peering-xconnect"
  subnet_name           = "peering-xconnect"
  segmentation_id       = var.peering_vlan_id
  subnet_cidr           = var.peering_cidr
  allocation_pool_start = var.peering_pool_start
  allocation_pool_end   = var.peering_pool_end
}

module "gateway" {
  source = "../../modules/vyos-ha-pair"

  image_name  = var.vyos_image_name
  flavor_name = var.vyos_flavor_name
  volume_type = var.volume_type

  node_names     = ["xconnect-gw-01", "xconnect-gw-02"]
  node_user_data = [file("${path.module}/cloud-init/gw-01.yaml"), file("${path.module}/cloud-init/gw-02.yaml")]
  sync_node_ips  = ["192.0.2.10", "192.0.2.11"]

  external_network_id = module.peering_vlan.network_id
  external_subnet_id  = module.peering_vlan.subnet_id
  external_node_ips   = var.external_node_ips
  external_vip        = var.external_vip

  internal_node_ips = ["169.254.1.10", "169.254.1.11"]
  internal_vip      = "169.254.1.9"
}
