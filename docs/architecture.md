# Architecture

## Cross-connect with HA VyOS gateways

The `vyos-ha-xconnect` example wires a tenant VPC to an upstream peer through a
redundant pair of VyOS routers. This is the reference topology the modules were
built around.

```mermaid
flowchart TB
    peer["upstream peer / carrier"]
    vlan["peering VLAN — network-vlan module"]
    evip["external VIP — 198.51.100.10"]
    v1["vyos-01 — VRRP priority 200"]
    v2["vyos-02 — VRRP priority 100"]
    ivip["internal VIP — 169.254.1.9"]
    transit["internal transit segment"]
    vpc["tenant VPC"]

    peer --> vlan --> evip
    evip --> v1
    evip --> v2
    v1 <-->|sync VRRP| v2
    v1 --> ivip
    v2 --> ivip
    ivip --> transit --> vpc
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

```mermaid
flowchart LR
    subgraph xconnect ["vyos-ha-xconnect example"]
        nv["network-vlan"] -->|"external network + subnet IDs"| vha["vyos-ha-pair"]
    end
    subgraph webapp ["web-app-vm example"]
        nv2["network-vlan"] -->|"network_name"| vm["vm-instance"]
    end
    sr["static-route — standalone, existing router"]
    ra["role-assignment — standalone, IAM"]
```

Each module owns a single concern and exposes IDs as outputs, so compositions
are explicit at the example layer rather than hidden inside the modules.
