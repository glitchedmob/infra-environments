locals {
  vm_user             = "admin"
  data_disk_interface = "scsi1"

  k3s_vms = {
    lz-k3s-01 = {
      node_name    = var.proxmox_nodes.x86_01
      ipv4_address = cidrhost(var.network_cidr, 10)
      role         = "server"
      memory_mb    = 30 * 1024
      cpu_cores    = 8
      cpu_type     = "x86-64-v3"
    }
    lz-k3s-02 = {
      node_name    = var.proxmox_nodes.x86_02
      ipv4_address = cidrhost(var.network_cidr, 11)
      role         = "server"
      memory_mb    = 14 * 1024
      cpu_cores    = 6
      cpu_type     = "x86-64-v3"
    }
    lz-k3s-03 = {
      node_name    = var.proxmox_nodes.x86_03
      ipv4_address = cidrhost(var.network_cidr, 12)
      role         = "server"
      memory_mb    = 30 * 1024
      cpu_cores    = 8
      cpu_type     = "x86-64-v2-AES"
    }
  }
}
