include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dns" {
  path = find_in_parent_folders("dns.hcl")
}

locals {
  netlify = read_terragrunt_config(find_in_parent_folders("netlify.hcl")).locals
}

inputs = {
  netlify_apex   = local.netlify.apex
  netlify_target = local.netlify.melissa
}
