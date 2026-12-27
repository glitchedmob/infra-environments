module "home_network" {
  source = "./modules/network"

  providers = {
    routeros.router = routeros.router
    routeros.switch = routeros.switch
  }

  network_name            = "home"
  vlan_id                 = var.networks.home.vlan
  router_parent_interface = routeros_interface_bridge.router_bridge.name
  switch_parent_interface = routeros_interface_bridge.switch_bridge.name
  network_cidr            = var.networks.home.cidr
  gateway_ip              = cidrhost(var.networks.home.cidr, 1)

  dhcp_pool_start = cidrhost(var.networks.home.cidr, 2)
  dhcp_pool_end   = cidrhost(var.networks.home.cidr, 254)

  switch_bridge_name = routeros_interface_bridge.switch_bridge.name

  switch_tagged_ports = [
    routeros_interface_bridge_port.switch_router.interface
  ]

  switch_access_ports = [
    routeros_interface_bridge_port.switch_home_devices.interface,
    routeros_interface_bridge_port.arm_node_01.interface,
    routeros_interface_bridge_port.switch_unused3.interface
  ]

  router_bridge_name = routeros_interface_bridge.router_bridge.name

  router_tagged_ports = [
    routeros_interface_bridge_port.router_switch.interface
  ]

  router_access_ports = [
    routeros_interface_bridge_port.router_home_devices.interface,
    routeros_interface_bridge_port.router_wap.interface,
    routeros_interface_bridge_port.router_unused.interface
  ]

  dns_records = {}
}

module "management_network" {
  source = "./modules/network"

  providers = {
    routeros.router = routeros.router
    routeros.switch = routeros.switch
  }

  network_name            = "management"
  vlan_id                 = var.networks.management.vlan
  router_parent_interface = routeros_interface_bridge.router_bridge.name
  switch_parent_interface = routeros_interface_bridge.switch_bridge.name
  network_cidr            = var.networks.management.cidr
  gateway_ip              = cidrhost(var.networks.management.cidr, 1)

  dhcp_pool_start = cidrhost(var.networks.management.cidr, 100)
  dhcp_pool_end   = cidrhost(var.networks.management.cidr, 254)

  router_bridge_name = routeros_interface_bridge.router_bridge.name

  router_tagged_ports = [
    routeros_interface_bridge_port.router_switch.interface
  ]

  router_access_ports = []

  switch_bridge_name = routeros_interface_bridge.switch_bridge.name

  switch_tagged_ports = [
    routeros_interface_bridge_port.switch_router.interface,
    routeros_interface_bridge_port.x86_node_01.interface,
    routeros_interface_bridge_port.x86_node_02.interface,
    routeros_interface_bridge_port.x86_node_03.interface,
  ]

  switch_access_ports = []

  dns_records = {
    (var.proxmox_nodes.x86_01) = {
      ip      = cidrhost(var.networks.management.cidr, 2)
      comment = "X86 Proxmox Node 01"
    }
    (var.proxmox_nodes.x86_02) = {
      ip      = cidrhost(var.networks.management.cidr, 3)
      comment = "X86 Proxmox Node 02"
    }
    (var.proxmox_nodes.x86_03) = {
      ip      = cidrhost(var.networks.management.cidr, 4)
      comment = "X86 Proxmox Node 03"
    }
    "arm-node-01" = {
      ip      = cidrhost(var.networks.management.cidr, 5)
      comment = "ARM Proxmox Node 01"
    }
    "arm-node-02" = {
      ip      = cidrhost(var.networks.management.cidr, 6)
      comment = "ARM Proxmox Node 02"
    }
  }
}

module "sgfdevs_network" {
  source = "./modules/network"

  providers = {
    routeros.router = routeros.router
    routeros.switch = routeros.switch
  }

  network_name            = "sgfdevs"
  vlan_id                 = var.networks.sgfdevs.vlan
  router_parent_interface = routeros_interface_bridge.router_bridge.name
  switch_parent_interface = routeros_interface_bridge.switch_bridge.name
  network_cidr            = var.networks.sgfdevs.cidr
  gateway_ip              = cidrhost(var.networks.sgfdevs.cidr, 1)

  dhcp_pool_start = cidrhost(var.networks.sgfdevs.cidr, 100)
  dhcp_pool_end   = cidrhost(var.networks.sgfdevs.cidr, 1022)

  router_bridge_name = routeros_interface_bridge.router_bridge.name

  router_tagged_ports = [
    routeros_interface_bridge_port.router_switch.interface
  ]

  router_access_ports = []

  switch_bridge_name = routeros_interface_bridge.switch_bridge.name

  switch_tagged_ports = [
    routeros_interface_bridge_port.switch_router.interface,
    routeros_interface_bridge_port.x86_node_01.interface,
    routeros_interface_bridge_port.x86_node_02.interface,
    routeros_interface_bridge_port.x86_node_03.interface,
  ]

  switch_access_ports = []

  dns_records = {}
}

module "lz_network" {
  source = "./modules/network"

  providers = {
    routeros.router = routeros.router
    routeros.switch = routeros.switch
  }

  network_name            = "lz"
  vlan_id                 = var.networks.lz.vlan
  router_parent_interface = routeros_interface_bridge.router_bridge.name
  switch_parent_interface = routeros_interface_bridge.switch_bridge.name
  network_cidr            = var.networks.lz.cidr
  gateway_ip              = cidrhost(var.networks.lz.cidr, 1)

  dhcp_pool_start = cidrhost(var.networks.lz.cidr, 100)
  dhcp_pool_end   = cidrhost(var.networks.lz.cidr, 1022)

  router_bridge_name = routeros_interface_bridge.router_bridge.name

  router_tagged_ports = [
    routeros_interface_bridge_port.router_switch.interface
  ]

  router_access_ports = []

  switch_bridge_name = routeros_interface_bridge.switch_bridge.name

  switch_tagged_ports = [
    routeros_interface_bridge_port.switch_router.interface,
    routeros_interface_bridge_port.x86_node_01.interface,
    routeros_interface_bridge_port.x86_node_02.interface,
    routeros_interface_bridge_port.x86_node_03.interface,
  ]

  switch_access_ports = []

  dns_records = {}
}
