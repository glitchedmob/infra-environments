include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  nodes    = read_terragrunt_config(find_in_parent_folders("nodes.hcl")).locals.proxmox_nodes
  networks = read_terragrunt_config(find_in_parent_folders("networks.hcl")).locals.networks
  proxmox  = read_terragrunt_config(find_in_parent_folders("proxmox.hcl")).locals
}

inputs = {
  network_vlans = { for name, network in local.networks : name => network.vlan }
  proxmox_nodes = values(local.nodes)
  proxmox_pools = local.proxmox.pools
}
