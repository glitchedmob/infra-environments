include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  edge = read_terragrunt_config(find_in_parent_folders("public-edge.hcl")).locals
}

inputs = {
  edge = local.edge
}
