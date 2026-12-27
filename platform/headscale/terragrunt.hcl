include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  nodes    = read_terragrunt_config("${get_repo_root()}/on-prem/nodes.hcl").locals.proxmox_nodes
  edge     = read_terragrunt_config("${get_repo_root()}/workloads/public-edge.hcl").locals
  networks = read_terragrunt_config("${get_repo_root()}/on-prem/networks.hcl").locals.networks
}

inputs = {
  headscale_host         = "${local.edge.headscale_name}.${local.edge.zone}"
  infra_public_edge_node = local.edge.node
  management_route       = local.networks.management.cidr
  lz_workload_cidr       = local.networks.lz.cidr
  sgfdevs_workload_cidr  = local.networks.sgfdevs.cidr
  proxmox_nodes          = values(local.nodes)
}
