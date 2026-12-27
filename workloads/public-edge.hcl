locals {
  zone           = "levizitting.com"
  node           = "x86-vps-node-02"
  headscale_name = "headscale"
  target         = "public-edge.${local.zone}"
}
