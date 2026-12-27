provider "aws" {
  region = var.aws_region
}

provider "proxmox" {
  endpoint = var.proxmox_endpoint
  username = var.proxmox_root_user
  password = var.proxmox_root_password
  insecure = true
}
