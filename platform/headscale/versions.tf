terraform {
  required_version = ">= 1.12"

  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.73"
    }
    headscale = {
      source  = "awlsring/headscale"
      version = "~> 0.5"
    }
    json-formatter = {
      source  = "TheNicholi/json-formatter"
      version = "~> 0.1"
    }
  }
}
