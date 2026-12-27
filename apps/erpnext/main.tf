locals {
  application_url = "https://finances.levizitting.com"

  secret_versions = {
    runtime  = 1
    database = 1
    backup   = 1
    oidc     = 1
  }

  bootstrap_oidc_client_secret = false
  rotate_oidc_client_secret    = false
}

ephemeral "random_password" "admin_password" {
  length  = 40
  special = false
}

ephemeral "random_bytes" "encryption_key" {
  length = 32
}

ephemeral "random_password" "database_root_password" {
  length  = 40
  special = false
}

ephemeral "random_password" "database_password" {
  length  = 40
  special = false
}

ephemeral "random_password" "restic_password" {
  length  = 40
  special = false
}
