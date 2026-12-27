locals {
  application_url = "https://mcp.levizitting.com"

  secret_versions = {
    jwt                   = 1
    better_auth           = 1
    credential_encryption = 1
    admin                 = 1
    backup                = 1
    oidc                  = 1
  }

  bootstrap_oidc_client_secret = false
  rotate_oidc_client_secret    = false
}

ephemeral "random_password" "jwt_secret" {
  length  = 64
  special = false
}

ephemeral "random_password" "better_auth_secret" {
  length  = 64
  special = false
}

ephemeral "random_bytes" "credential_encryption_key" {
  length = 32
}

ephemeral "random_password" "admin_password" {
  length  = 40
  special = false
}

ephemeral "random_password" "restic_password" {
  length  = 40
  special = false
}
