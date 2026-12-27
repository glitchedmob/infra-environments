variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}

provider "headscale" {
  api_key  = var.headscale_api_key
  endpoint = "https://${var.headscale_host}"
}
