locals {
  nodes = {
    node1 = {
      name        = var.node_names[0]
      sync_ip     = var.sync_node_ips[0]
      external_ip = var.external_node_ips[0]
      internal_ip = var.internal_node_ips[0]
      user_data   = var.node_user_data[0]
    }
    node2 = {
      name        = var.node_names[1]
      sync_ip     = var.sync_node_ips[1]
      external_ip = var.external_node_ips[1]
      internal_ip = var.internal_node_ips[1]
      user_data   = var.node_user_data[1]
    }
  }
}
