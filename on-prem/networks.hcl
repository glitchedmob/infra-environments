locals {
  networks = {
    home       = { vlan = 10, cidr = "192.168.1.0/24" }
    management = { vlan = 11, cidr = "10.0.0.0/24" }
    lz         = { vlan = 12, cidr = "10.20.0.0/22" }
    sgfdevs    = { vlan = 13, cidr = "10.20.4.0/22" }
  }
}
