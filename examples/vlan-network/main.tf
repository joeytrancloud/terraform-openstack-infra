module "vlan" {
  source = "../../modules/network-vlan"

  tenant_id             = var.tenant_id
  network_name          = "vlan-1000-example"
  subnet_name           = "vlan-1000-example"
  network_description   = "Example provider VLAN"
  segmentation_id       = 1000
  subnet_cidr           = "10.20.30.0/28"
  allocation_pool_start = "10.20.30.4"
  allocation_pool_end   = "10.20.30.14"
}
