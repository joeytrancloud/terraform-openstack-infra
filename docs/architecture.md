# Architecture

## Cross-connect with HA VyOS gateways

The `vyos-ha-xconnect` example wires a tenant VPC to an upstream peer through a
redundant pair of VyOS routers. This is the reference topology the modules were
built around.

```
      upstream peer / carrier
                |
        peering VLAN (network-vlan)
                |
        external VIP  (198.51.100.10)
        /                          \
  [ vyos-01 ]                    [ vyos-02 ]
   priority 200   == sync VRRP ==   priority 100
        \                          /
        internal VIP (169.254.1.9)
                |
        internal transit segment
                |
            tenant VPC
```

### Failure behaviour

- The two nodes exchange VRRP over a dedicated **sync** segment. Under normal
  operation `vyos-01` (priority 200) is master and owns both VIPs.
- If `vyos-01` fails, VRRP promotes `vyos-02`, which takes over the external and
  internal VIPs. Upstream and downstream next-hops are unchanged, so traffic
  continues without reconfiguration.
- VIP addresses are reserved in Neutron by unbound ports (`admin_state_up =
  false`); port security is disabled on data-plane ports so a node can forward
  and answer for addresses it does not own.

## Module composition

```
network-vlan ──> (external_network_id / external_subnet_id) ──> vyos-ha-pair
                                                                     │
                                    creates sync + internal segments ┘

network-vlan ──> (network_name) ──> vm-instance          # web-app-vm example

static-route ──> attaches to an existing router          # standalone

role-assignment ──> resolves project names to IDs        # standalone (IAM)
```

Each module owns a single concern and exposes IDs as outputs, so compositions
are explicit at the example layer rather than hidden inside the modules.
