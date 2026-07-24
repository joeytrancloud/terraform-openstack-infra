resource "openstack_networking_port_v2" "router" {
  name           = var.port_name
  network_id     = var.network_id
  admin_state_up = true

  fixed_ip {
    subnet_id  = var.subnet_id
    ip_address = var.router_port_ip
  }
}

resource "openstack_networking_router_interface_v2" "this" {
  router_id = var.router_id
  port_id   = openstack_networking_port_v2.router.id
}

resource "openstack_networking_router_route_v2" "this" {
  depends_on = [openstack_networking_router_interface_v2.this]

  for_each         = toset(var.destination_cidrs)
  router_id        = var.router_id
  destination_cidr = each.value
  next_hop         = var.next_hop
}
