data "openstack_images_image_v2" "boot" {
  name = var.image_name
}

data "openstack_compute_flavor_v2" "this" {
  name = var.flavor_name
}

resource "openstack_compute_keypair_v2" "this" {
  count      = var.public_key == null ? 0 : 1
  name       = "${var.name}-key"
  public_key = var.public_key
}

resource "openstack_blockstorage_volume_v3" "boot" {
  name        = "${var.name}-boot"
  description = "Boot volume for ${var.name}"
  size        = var.volume_size
  volume_type = var.volume_type
  image_id    = data.openstack_images_image_v2.boot.id
}

resource "openstack_compute_instance_v2" "this" {
  name              = var.name
  flavor_id         = data.openstack_compute_flavor_v2.this.id
  key_pair          = var.public_key == null ? null : openstack_compute_keypair_v2.this[0].name
  security_groups   = var.security_groups
  availability_zone = var.availability_zone
  user_data         = var.user_data

  block_device {
    uuid                  = openstack_blockstorage_volume_v3.boot.id
    source_type           = "volume"
    destination_type      = "volume"
    boot_index            = 0
    delete_on_termination = true
  }

  network {
    name = var.network_name
  }
}
