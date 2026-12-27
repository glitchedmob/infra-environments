provider "aws" {
  region = var.aws_region
}

provider "uptimekuma" {
  endpoint = var.uptimekuma_endpoint
}
