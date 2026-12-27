include "root" {
  path = find_in_parent_folders("root.hcl")
}

inputs = {
  proxmox_nodes = ["x86-node-01", "x86-node-02"]
}
