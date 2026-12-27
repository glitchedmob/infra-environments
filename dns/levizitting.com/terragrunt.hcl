include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dns" {
  path = find_in_parent_folders("dns.hcl")
}

locals {
  netlify = read_terragrunt_config(find_in_parent_folders("netlify.hcl")).locals
  edge    = read_terragrunt_config("${get_repo_root()}/workloads/public-edge.hcl").locals
  k3s     = read_terragrunt_config("${get_repo_root()}/workloads/lz-k3s.hcl").locals
}

inputs = {
  netlify_apex       = local.netlify.apex
  netlify_target     = local.netlify.levi
  public_edge_target = local.edge.target
  k3s_tunnel_name    = local.k3s.tunnel_name
}
