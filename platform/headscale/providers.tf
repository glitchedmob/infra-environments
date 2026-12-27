provider "aws" {
  region = var.aws_region
}

provider "headscale" {
  endpoint = "https://${var.headscale_host}"
}
