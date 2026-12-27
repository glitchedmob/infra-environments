provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true
}

variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}

provider "b2" {
  application_key_id = var.b2_application_key_id
  application_key    = var.b2_application_key
}

provider "cloudflare" {
  api_token = var.cloudflare_lz_api_token
}
