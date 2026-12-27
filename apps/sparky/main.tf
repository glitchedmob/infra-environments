locals {
  application_url  = "https://sparky.levizitting.com"
  ses_from_address = "sparky@levizitting.com"
  ses_policy_arn   = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/applications/levizitting-com/LevizittingComSESSender"

  secret_versions = {
    runtime = 1
    smtp    = 1
    backup  = 1
    oidc    = 1
  }

  bootstrap_oidc_client_secret = false
  rotate_oidc_client_secret    = false
}

ephemeral "random_password" "api_encryption_key" {
  length           = 64
  upper            = false
  lower            = false
  numeric          = false
  special          = true
  override_special = "abcdef0123456789"
}

ephemeral "random_password" "better_auth_secret" {
  length  = 64
  special = false
}

ephemeral "random_password" "restic_password" {
  length  = 40
  special = false
}
