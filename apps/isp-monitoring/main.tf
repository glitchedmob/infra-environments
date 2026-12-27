locals {
  secret_versions = {
    app_key        = 1
    admin_password = 1
    backup         = 1
  }
}

ephemeral "random_password" "app_key" {
  length  = 32
  special = false
}

ephemeral "random_password" "admin_password" {
  length  = 40
  special = false
}

ephemeral "random_password" "restic_password" {
  length  = 40
  special = false
}
