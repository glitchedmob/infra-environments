provider "vultr" {
  api_key = var.vultr_api_token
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
  application_key_id = var.public_edge_b2_application_key_id
  application_key    = var.public_edge_b2_application_key
}

provider "cloudflare" {
  api_token = var.cloudflare_lz_api_token
}
