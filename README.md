# terraform-openstack-infra

Reusable Terraform modules for provisioning networking and compute on OpenStack,
with a focus on multi-tenant VPC connectivity: provider VLANs, instances, IAM
role assignment, static routing, and highly-available VyOS gateways for
site-to-site cross-connect.

Modules are provider-version pinned, documented, and consumed through worked
examples under [`examples/`](examples/).

## Layout

```
.
├── modules/            # reusable, self-contained modules
│   ├── network-vlan/     provider VLAN network + subnet
│   ├── vm-instance/      volume-backed Nova instance + cloud-init
│   ├── vyos-ha-pair/     active/standby VyOS gateway pair (VRRP)
│   ├── role-assignment/  grant a user a role across many projects
│   └── static-route/     router port + static routes to a next hop
├── examples/           # runnable compositions of the modules
│   ├── vlan-network/
│   ├── web-app-vm/
│   ├── grant-user-roles/
│   └── vyos-ha-xconnect/
└── docs/
    └── architecture.md
```

## Modules

| Module | Purpose |
|--------|---------|
| [`network-vlan`](modules/network-vlan) | Create a provider VLAN network and a DHCP-enabled subnet. |
| [`vm-instance`](modules/vm-instance) | Boot a volume-backed instance from a Glance image, with optional keypair and cloud-init. |
| [`vyos-ha-pair`](modules/vyos-ha-pair) | Provision an active/standby VyOS gateway pair with sync, external, and internal segments and floating VIPs. |
| [`role-assignment`](modules/role-assignment) | Grant a user a role across one or more projects, resolving project names to IDs. |
| [`static-route`](modules/static-route) | Attach a router port and program static routes through a next hop. |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.3 |
| terraform-provider-openstack/openstack | >= 1.53 |

## Authentication

Credentials are never committed. Modules and examples authenticate through
either:

- a [`clouds.yaml`](https://docs.openstack.org/openstacksdk/latest/user/config/configuration.html)
  entry selected by the `cloud` variable, or
- the standard `OS_*` environment variables (`OS_AUTH_URL`, `OS_USERNAME`, ...).

## Usage

```bash
cd examples/vlan-network
cp terraform.tfvars.example terraform.tfvars   # fill in your values
terraform init
terraform plan
terraform apply
```

Each example carries a `terraform.tfvars.example` with placeholder values. Real
`*.tfvars`, state, and credentials are excluded by [`.gitignore`](.gitignore).

## Development

```bash
terraform fmt -recursive
terraform -chdir=examples/vlan-network init -backend=false
terraform -chdir=examples/vlan-network validate
```

CI runs `fmt -check` and `validate` on every example on push and pull request;
see [`.github/workflows/terraform.yml`](.github/workflows/terraform.yml).

## License

[MIT](LICENSE).
