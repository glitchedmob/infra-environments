include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  openbao = read_terragrunt_config("${get_repo_root()}/platform/openbao.hcl").inputs
}

inputs = {
  openbao_host            = local.openbao.openbao_host
  applications_mount_path = local.openbao.applications_mount_path
}
