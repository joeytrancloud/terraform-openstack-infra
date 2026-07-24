# Boots a single web server on its own VLAN. Demonstrates composing the
# network-vlan and vm-instance modules.

module "network" {
  source = "../../modules/network-vlan"

  tenant_id             = var.tenant_id
  network_name          = "web-app-net"
  subnet_name           = "web-app-net"
  segmentation_id       = var.segmentation_id
  subnet_cidr           = "10.30.0.0/24"
  allocation_pool_start = "10.30.0.10"
  allocation_pool_end   = "10.30.0.200"
}

module "web" {
  source = "../../modules/vm-instance"

  name         = "web-01"
  image_name   = var.image_name
  flavor_name  = var.flavor_name
  volume_type  = var.volume_type
  network_name = module.network.network_name
  public_key   = var.public_key
  user_data    = file("${path.module}/cloud-init.yaml")
}
