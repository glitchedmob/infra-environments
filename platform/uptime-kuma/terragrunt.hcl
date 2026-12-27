include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  nodes = read_terragrunt_config("${get_repo_root()}/on-prem/nodes.hcl").locals.proxmox_nodes
}

inputs = {
  proxmox_nodes = [local.nodes.x86_01, local.nodes.x86_02]
}
