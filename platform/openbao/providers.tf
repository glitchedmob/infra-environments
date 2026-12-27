provider "aws" {
  region = var.aws_region
}

provider "vault" {
  address         = "https://${var.openbao_host}"
  skip_tls_verify = true
}
