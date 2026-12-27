locals {
  node_02_hostname   = "x86-vps-node-02"
  node_02_plan       = "vc2-2c-2gb"
  node_02_os_id      = 2625 # Debian 13 x64
  ssh_user           = "admin"
  dns_record_comment = "managedBy=tf,repo=glitchedmob/infra-public-edge"
  headscale_hostname = "headscale"
}

# Node 02 uses this existing key. Preserve its name and SSM path to avoid
# rotating the key or changing the instance's cloud-init user data.
module "ssh_key" {
  source               = "git::https://github.com/glitchedmob/infra-shared.git//src/tf/modules/ssh-key?ref=1d8a98b165734109a220862595a37c9abfce8d0e"
  name                 = "x86-vps-node-01"
  key_version          = 2
  ssm_private_key_path = "/homelab/x86-vps-node-01/ssh-private-key"
}

resource "vultr_instance" "node_02" {
  plan              = local.node_02_plan
  region            = var.vultr_region
  os_id             = local.node_02_os_id
  label             = local.node_02_hostname
  hostname          = local.node_02_hostname
  enable_ipv6       = true
  backups           = "disabled"
  ddos_protection   = false
  firewall_group_id = vultr_firewall_group.node_02.id
  user_data = templatefile("${path.module}/cloud-config.yml.tftpl", {
    ssh_keys = [module.ssh_key.public_key]
    user     = local.ssh_user
  })
}
