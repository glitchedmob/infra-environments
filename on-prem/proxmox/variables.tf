variable "aws_region" {
  description = "AWS region for SSM parameters"
  type        = string
  default     = "us-east-2"
}

variable "proxmox_endpoint" {
  description = "Proxmox API endpoint (omit /api2/json)"
  type        = string
}

variable "proxmox_root_user" {
  description = "Proxmox root username with realm (e.g. root@pam)"
  type        = string
}

variable "proxmox_root_password" {
  description = "Proxmox root password"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "proxmox_token_rotation_version" {
  description = "Rotation version for Proxmox API token secrets in SSM"
  type        = number
  default     = 1
}

variable "network_vlans" {
  type = map(number)
}

variable "proxmox_nodes" {
  type = list(string)
}

variable "proxmox_pools" {
  type = map(object({
    id     = string
    bridge = string
  }))
}
