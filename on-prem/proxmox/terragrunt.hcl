include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "on_prem" {
  path = find_in_parent_folders("on-prem.hcl")
}

dependencies {
  paths = ["../network"]
}
