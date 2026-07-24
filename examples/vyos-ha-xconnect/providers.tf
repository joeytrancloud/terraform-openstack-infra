terraform {
  required_version = ">= 1.3"

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = ">= 1.53"
    }
  }
}

# Credentials are read from a clouds.yaml entry selected by var.cloud, or from
# standard OS_* environment variables. Never commit clouds.yaml.
provider "openstack" {
  cloud = var.cloud
}
