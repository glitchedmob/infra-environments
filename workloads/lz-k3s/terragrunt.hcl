include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  nodes    = read_terragrunt_config("${get_repo_root()}/on-prem/nodes.hcl").locals.proxmox_nodes
  k3s      = read_terragrunt_config(find_in_parent_folders("lz-k3s.hcl")).locals
  networks = read_terragrunt_config("${get_repo_root()}/on-prem/networks.hcl").locals.networks
  pool     = read_terragrunt_config("${get_repo_root()}/on-prem/proxmox.hcl").locals.pools.lz
}

inputs = {
  proxmox_nodes           = local.nodes
  proxmox_pool_id         = local.pool.id
  network_bridge          = local.pool.bridge
  network_cidr            = local.networks.lz.cidr
  k3s_tunnel_name         = local.k3s.tunnel_name
  ssm_key_prefix          = local.k3s.ssm_key_prefix
  dex_client_secret_paths = local.k3s.dex_client_secret_paths
}
