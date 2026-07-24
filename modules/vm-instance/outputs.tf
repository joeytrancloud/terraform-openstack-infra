output "instance_id" {
  description = "ID of the created instance."
  value       = openstack_compute_instance_v2.this.id
}

output "private_ip" {
  description = "Primary fixed IP of the instance."
  value       = openstack_compute_instance_v2.this.access_ip_v4
}

output "boot_volume_id" {
  description = "ID of the boot volume."
  value       = openstack_blockstorage_volume_v3.boot.id
}
