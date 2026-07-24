# static-route

Attaches a dedicated port to a router and programs one or more static routes
through a shared next hop. Useful for stitching tenant networks to an upstream
gateway or transit VLAN.

## Usage

```hcl
module "routes" {
  source = "../../modules/static-route"

  router_id         = var.router_id
  network_id        = var.transit_network_id
  subnet_id         = var.transit_subnet_id
  router_port_ip    = "169.254.0.2"
  next_hop          = "169.254.0.1"
  destination_cidrs = ["10.100.0.0/24", "10.101.0.0/24"]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| router_id | Router to attach the interface and routes to | `string` | n/a | yes |
| network_id | Network the router port lives on | `string` | n/a | yes |
| subnet_id | Subnet the router port takes its fixed IP from | `string` | n/a | yes |
| router_port_ip | Fixed IP for the router port | `string` | n/a | yes |
| next_hop | Next-hop address for the static routes | `string` | n/a | yes |
| destination_cidrs | Destination CIDRs to route via next_hop | `list(string)` | n/a | yes |
| port_name | Name of the router port | `string` | `"router-static-route-port"` | no |

## Outputs

| Name | Description |
|------|-------------|
| port_id | ID of the created router port |
| route_destinations | Destination CIDRs configured |
