resource "vault_policy" "secrets" {
  name   = "sparky-secrets"
  policy = <<-EOT
    path "auth/token/lookup-self" {
      capabilities = ["read"]
    }

    path "auth/token/renew-self" {
      capabilities = ["update"]
    }

    path "${var.applications_mount_path}/data/sparky/*" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_kubernetes_auth_backend_role" "secrets" {
  backend                          = var.kubernetes_auth_path
  role_name                        = "sparky-secrets"
  bound_service_account_names      = ["sparky-secrets"]
  bound_service_account_namespaces = ["sparky"]
  token_policies                   = [vault_policy.secrets.name]
  token_no_default_policy          = true
  token_ttl                        = 900
  token_max_ttl                    = 900
}

resource "vault_kv_secret_v2" "oidc" {
  mount        = var.applications_mount_path
  name         = "sparky/oidc"
  disable_read = true
  data_json_wo = jsonencode({
    clientId     = zitadel_application_oidc.sparky.client_id
    clientSecret = one(ephemeral.zitadel_application_oidc_client_secret.sparky[*].client_secret)
    issuerUrl    = "https://${var.zitadel_domain}"
  })
  data_json_wo_version = local.secret_versions.oidc
}

resource "vault_kv_secret_v2" "runtime" {
  mount        = var.applications_mount_path
  name         = "sparky/runtime"
  disable_read = true
  data_json_wo = jsonencode({
    apiEncryptionKey = ephemeral.random_password.api_encryption_key.result
    betterAuthSecret = ephemeral.random_password.better_auth_secret.result
  })
  data_json_wo_version = local.secret_versions.runtime
}

resource "vault_kv_secret_v2" "smtp" {
  mount        = var.applications_mount_path
  name         = "sparky/smtp"
  disable_read = true
  data_json_wo = jsonencode({
    smtpFrom     = local.ses_from_address
    smtpPassword = aws_iam_access_key.ses.ses_smtp_password_v4
    smtpUser     = aws_iam_access_key.ses.id
  })
  data_json_wo_version = local.secret_versions.smtp
}

resource "vault_kv_secret_v2" "backup" {
  mount        = var.applications_mount_path
  name         = "sparky/backup"
  disable_read = true
  data_json_wo = jsonencode({
    resticPassword = ephemeral.random_password.restic_password.result
  })
  data_json_wo_version = local.secret_versions.backup
}
