# Active/standby VyOS gateway pair with three attachments per node:
#   1. sync      - private L2 segment carrying VRRP/conntrack-sync between nodes
#   2. external  - upstream/peering VLAN provided by the caller
#   3. internal  - transit segment toward the protected VPC
# Each attachment has a node port per VyOS plus an unbound VIP port whose fixed
# IP is owned by whichever node is VRRP master.

data "openstack_images_image_v2" "vyos" {
  name = var.image_name
}

data "openstack_compute_flavor_v2" "vyos" {
  name = var.flavor_name
}

# --- Boot volumes -----------------------------------------------------------

resource "openstack_blockstorage_volume_v3" "boot" {
  for_each = local.nodes

  name        = "${each.value.name}-boot"
  description = "Boot volume for ${each.value.name}"
  size        = var.volume_size
  volume_type = var.volume_type
  image_id    = data.openstack_images_image_v2.vyos.id
}

# --- Sync segment (VRRP / state sync) ---------------------------------------

resource "openstack_networking_network_v2" "sync" {
  name           = var.sync_network_name
  admin_state_up = true
}

resource "openstack_networking_subnet_v2" "sync" {
  name        = "${var.sync_network_name}-subnet"
  network_id  = openstack_networking_network_v2.sync.id
  cidr        = var.sync_cidr
  ip_version  = 4
  enable_dhcp = true
}

# --- Internal (peer-to-VPC) segment -----------------------------------------

resource "openstack_networking_network_v2" "internal" {
  name           = var.internal_network_name
  admin_state_up = true
}

resource "openstack_networking_subnet_v2" "internal" {
  name       = "${var.internal_network_name}-subnet"
  network_id = openstack_networking_network_v2.internal.id
  cidr       = var.internal_cidr
  ip_version = 4
}

# --- Node ports (one per node, per segment) ---------------------------------

resource "openstack_networking_port_v2" "sync" {
  for_each = local.nodes

  name                  = "${each.value.name}-sync"
  network_id            = openstack_networking_network_v2.sync.id
  admin_state_up        = true
  port_security_enabled = false

  fixed_ip {
    subnet_id  = openstack_networking_subnet_v2.sync.id
    ip_address = each.value.sync_ip
  }
}

resource "openstack_networking_port_v2" "external" {
  for_each = local.nodes

  name                  = "${each.value.name}-external"
  network_id            = var.external_network_id
  admin_state_up        = true
  port_security_enabled = false

  fixed_ip {
    subnet_id  = var.external_subnet_id
    ip_address = each.value.external_ip
  }
}

resource "openstack_networking_port_v2" "internal" {
  for_each = local.nodes

  name                  = "${each.value.name}-internal"
  network_id            = openstack_networking_network_v2.internal.id
  admin_state_up        = true
  port_security_enabled = false

  fixed_ip {
    subnet_id  = openstack_networking_subnet_v2.internal.id
    ip_address = each.value.internal_ip
  }
}

# --- VIP ports (unbound; floated by the VRRP master) ------------------------

resource "openstack_networking_port_v2" "vip_external" {
  name                  = "vip-external"
  network_id            = var.external_network_id
  admin_state_up        = false
  port_security_enabled = false

  fixed_ip {
    subnet_id  = var.external_subnet_id
    ip_address = var.external_vip
  }
}

resource "openstack_networking_port_v2" "vip_internal" {
  name                  = "vip-internal"
  network_id            = openstack_networking_network_v2.internal.id
  admin_state_up        = false
  port_security_enabled = false

  fixed_ip {
    subnet_id  = openstack_networking_subnet_v2.internal.id
    ip_address = var.internal_vip
  }
}

# --- Instances --------------------------------------------------------------

resource "openstack_compute_instance_v2" "vyos" {
  for_each = local.nodes

  name              = each.value.name
  image_id          = data.openstack_images_image_v2.vyos.id
  flavor_id         = data.openstack_compute_flavor_v2.vyos.flavor_id
  security_groups   = var.security_groups
  availability_zone = var.availability_zone
  user_data         = each.value.user_data

  network {
    port = openstack_networking_port_v2.sync[each.key].id
  }

  network {
    port = openstack_networking_port_v2.external[each.key].id
  }

  network {
    port = openstack_networking_port_v2.internal[each.key].id
  }

  block_device {
    uuid                  = openstack_blockstorage_volume_v3.boot[each.key].id
    source_type           = "volume"
    destination_type      = "volume"
    boot_index            = 0
    delete_on_termination = true
  }
}
