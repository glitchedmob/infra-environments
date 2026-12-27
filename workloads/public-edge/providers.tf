provider "vultr" {}

provider "aws" {
  region = var.aws_region
}

provider "b2" {
  application_key_id = var.public_edge_b2_application_key_id
  application_key    = var.public_edge_b2_application_key
}

provider "cloudflare" {}
