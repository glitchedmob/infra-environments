terraform {
  required_version = ">= 1.12"

  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.73"
    }
    uptimekuma = {
      source  = "breml/uptimekuma"
      version = "~> 0.5"
    }
  }
}
