variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}

provider "proxmox" {
  endpoint = var.proxmox_endpoint
  username = var.proxmox_root_user
  password = var.proxmox_root_password
  insecure = true
}
