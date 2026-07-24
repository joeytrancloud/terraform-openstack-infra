# vyos-ha-pair

Provisions an active/standby [VyOS](https://vyos.io/) gateway pair on OpenStack
for site-to-site interconnect (cross-connect / peering) between a tenant VPC and
an upstream network.

Each node is attached to three segments:

| Segment | Origin | Purpose |
|---------|--------|---------|
| **sync** | created by the module | Private L2 link carrying VRRP and connection-state sync between the two nodes |
| **external** | supplied by the caller | Upstream peering VLAN |
| **internal** | created by the module | Transit segment toward the protected VPC |

On each of the external and internal segments the module creates an unbound
**VIP port**. Its fixed IP is claimed by whichever node currently holds VRRP
mastership, giving a stable next-hop that survives node failure. VyOS itself is
configured through per-node cloud-init `user_data` (VRRP priorities, interface
addressing, routing).

## Topology

```
        upstream / peering VLAN (external_network_id)
                         |
              external VIP (external_vip)
             /                          \
      [ vyos-01 ] ==== sync (VRRP) ==== [ vyos-02 ]
             \                          /
              internal VIP (internal_vip)
                         |
              internal transit -> VPC
```

## Usage

```hcl
module "gateway" {
  source = "../../modules/vyos-ha-pair"

  image_name  = "vyos-1.5"
  flavor_name = "2C2G"
  volume_type = "ssd"

  node_names        = ["gw-01", "gw-02"]
  node_user_data    = [file("cloud-init/gw-01.yaml"), file("cloud-init/gw-02.yaml")]
  sync_node_ips     = ["192.0.2.10", "192.0.2.11"]

  external_network_id = module.peering_vlan.network_id
  external_subnet_id  = module.peering_vlan.subnet_id
  external_node_ips   = ["198.51.100.11", "198.51.100.12"]
  external_vip        = "198.51.100.10"

  internal_node_ips = ["169.254.1.10", "169.254.1.11"]
  internal_vip      = "169.254.1.9"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| image_name | VyOS Glance image name | `string` | n/a | yes |
| flavor_name | Compute flavor per node | `string` | n/a | yes |
| volume_type | Cinder volume type for boot volumes | `string` | n/a | yes |
| volume_size | Boot volume size (GB) per node | `number` | `10` | no |
| availability_zone | AZ for both nodes | `string` | `null` | no |
| security_groups | Security groups per node | `list(string)` | `["default"]` | no |
| node_names | `[primary, secondary]` node names | `list(string)` | n/a | yes |
| node_user_data | `[primary, secondary]` cloud-init docs | `list(string)` | n/a | yes |
| sync_network_name | Name of the sync network | `string` | `"vyos-sync"` | no |
| sync_cidr | CIDR of the sync subnet | `string` | `"192.0.2.0/28"` | no |
| sync_node_ips | `[primary, secondary]` sync IPs | `list(string)` | n/a | yes |
| external_network_id | Caller-provided peering network ID | `string` | n/a | yes |
| external_subnet_id | Caller-provided peering subnet ID | `string` | n/a | yes |
| external_node_ips | `[primary, secondary]` external IPs | `list(string)` | n/a | yes |
| external_vip | VRRP VIP on the external segment | `string` | n/a | yes |
| internal_network_name | Name of the internal transit network | `string` | `"vyos-internal"` | no |
| internal_cidr | CIDR of the internal subnet | `string` | `"169.254.1.0/24"` | no |
| internal_node_ips | `[primary, secondary]` internal IPs | `list(string)` | n/a | yes |
| internal_vip | VRRP VIP on the internal segment | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| instance_ids | Map of node key to instance ID |
| external_vip | VIP on the external/peering segment |
| internal_vip | VIP on the internal/transit segment |
| sync_network_id | ID of the sync network |
| internal_network_id | ID of the internal transit network |

## Notes

- Port security is disabled on all data-plane ports so VyOS can forward and
  source-NAT traffic for addresses it does not own.
- The VIP ports are created with `admin_state_up = false`; they carry no traffic
  on their own and exist to reserve the VIP addresses in Neutron. VRRP on the
  nodes is what actually answers for them.
