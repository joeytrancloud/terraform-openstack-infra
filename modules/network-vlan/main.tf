resource "openstack_networking_network_v2" "this" {
  name           = var.network_name
  description    = var.network_description
  admin_state_up = true
  mtu            = var.mtu
  tenant_id      = var.tenant_id

  segments {
    physical_network = var.physical_network
    segmentation_id  = var.segmentation_id
    network_type     = var.network_type
  }
}

resource "openstack_networking_subnet_v2" "this" {
  name        = var.subnet_name
  network_id  = openstack_networking_network_v2.this.id
  cidr        = var.subnet_cidr
  ip_version  = 4
  enable_dhcp = var.enable_dhcp

  allocation_pool {
    start = var.allocation_pool_start
    end   = var.allocation_pool_end
  }
}
