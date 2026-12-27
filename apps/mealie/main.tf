locals {
  application_url = "https://mealie.levizitting.com"

  secret_versions = {
    runtime = 1
    backup  = 1
    oidc    = 1
  }

  bootstrap_oidc_client_secret = false
  rotate_oidc_client_secret    = false
}

ephemeral "random_password" "session_secret" {
  length  = 64
  special = false
}

ephemeral "random_password" "restic_password" {
  length  = 40
  special = false
}
