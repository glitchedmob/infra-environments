variable "router_host" {
  description = "MikroTik Router IP or hostname (e.g., 172.20.20.10)"
  type        = string
}

variable "router_username" {
  description = "MikroTik Router API username"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "router_password" {
  description = "MikroTik Router API password"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "switch_host" {
  description = "MikroTik Switch IP or hostname (e.g., 172.20.20.11)"
  type        = string
}

variable "switch_username" {
  description = "MikroTik Switch API username"
  type        = string
  default     = "admin"
  sensitive   = true
  ephemeral   = true
}

variable "switch_password" {
  description = "MikroTik Switch API password"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "networks" {
  type = map(object({
    vlan = number
    cidr = string
  }))
}

variable "proxmox_nodes" {
  type = map(string)
}
