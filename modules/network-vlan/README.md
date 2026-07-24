# network-vlan

Creates a provider VLAN network and a DHCP-enabled subnet on OpenStack Neutron.

## Usage

```hcl
module "vlan" {
  source = "../../modules/network-vlan"

  tenant_id             = var.tenant_id
  network_name          = "vlan-1000-example"
  subnet_name           = "vlan-1000-example"
  segmentation_id       = 1000
  subnet_cidr           = "10.20.30.0/28"
  allocation_pool_start = "10.20.30.4"
  allocation_pool_end   = "10.20.30.14"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| tenant_id | Project (tenant) ID that owns the network | `string` | n/a | yes |
| network_name | Name of the VLAN network | `string` | n/a | yes |
| segmentation_id | 802.1Q VLAN ID for the provider segment | `number` | n/a | yes |
| subnet_name | Name of the subnet | `string` | n/a | yes |
| subnet_cidr | IPv4 CIDR of the subnet | `string` | n/a | yes |
| allocation_pool_start | First address of the DHCP pool | `string` | n/a | yes |
| allocation_pool_end | Last address of the DHCP pool | `string` | n/a | yes |
| network_description | Description of the network | `string` | `""` | no |
| enable_dhcp | Enable DHCP on the subnet | `bool` | `true` | no |
| mtu | Network MTU | `number` | `1500` | no |
| network_type | Provider network type | `string` | `"vlan"` | no |
| physical_network | Physical provider network to bind to | `string` | `"physnet1"` | no |

## Outputs

| Name | Description |
|------|-------------|
| network_id | ID of the created network |
| network_name | Name of the created network |
| subnet_id | ID of the created subnet |
