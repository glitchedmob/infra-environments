include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  nodes    = read_terragrunt_config(find_in_parent_folders("nodes.hcl")).locals.proxmox_nodes
  networks = read_terragrunt_config(find_in_parent_folders("networks.hcl")).locals.networks
}

inputs = {
  proxmox_nodes = local.nodes
  networks      = local.networks
}
