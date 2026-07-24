# vm-instance

Boots a Nova instance from a volume created off a Glance image. Optionally
creates a keypair and runs cloud-init user data on first boot.

## Usage

```hcl
module "web" {
  source = "../../modules/vm-instance"

  name         = "web-01"
  image_name   = "ubuntu-22.04"
  flavor_name  = "2C2G"
  network_name = "app-net"
  volume_type  = "ssd"
  volume_size  = 40
  public_key   = file("~/.ssh/id_rsa.pub")
  user_data    = file("${path.module}/cloud-init.yaml")
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Instance name (prefix for keypair and volume) | `string` | n/a | yes |
| image_name | Glance image to boot from | `string` | n/a | yes |
| flavor_name | Compute flavor | `string` | n/a | yes |
| network_name | Network for the primary NIC | `string` | n/a | yes |
| volume_type | Cinder volume type for the boot volume | `string` | n/a | yes |
| volume_size | Boot volume size in GB | `number` | `40` | no |
| availability_zone | AZ to schedule in | `string` | `null` | no |
| security_groups | Security groups to attach | `list(string)` | `["default"]` | no |
| public_key | SSH public key; `null` skips keypair | `string` | `null` | no |
| user_data | cloud-init user data | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| instance_id | ID of the created instance |
| private_ip | Primary fixed IP |
| boot_volume_id | ID of the boot volume |
