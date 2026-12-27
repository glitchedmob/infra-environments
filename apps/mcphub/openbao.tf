resource "vault_policy" "secrets" {
  name   = "mcphub-secrets"
  policy = <<-EOT
    path "auth/token/lookup-self" {
      capabilities = ["read"]
    }

    path "auth/token/renew-self" {
      capabilities = ["update"]
    }

    path "${var.applications_mount_path}/data/mcphub/*" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_kubernetes_auth_backend_role" "secrets" {
  backend                          = var.kubernetes_auth_path
  role_name                        = "mcphub-secrets"
  bound_service_account_names      = ["mcphub-secrets"]
  bound_service_account_namespaces = ["mcphub"]
  token_policies                   = [vault_policy.secrets.name]
  token_no_default_policy          = true
  token_ttl                        = 900
  token_max_ttl                    = 900
}

resource "vault_kv_secret_v2" "oidc" {
  mount        = var.applications_mount_path
  name         = "mcphub/oidc"
  disable_read = true
  data_json_wo = jsonencode({
    providerId   = "zitadel"
    clientId     = zitadel_application_oidc.mcphub.client_id
    clientSecret = one(ephemeral.zitadel_application_oidc_client_secret.mcphub[*].client_secret)
    issuerUrl    = "https://${var.zitadel_domain}"
  })
  data_json_wo_version = local.secret_versions.oidc
}

resource "vault_kv_secret_v2" "jwt" {
  mount        = var.applications_mount_path
  name         = "mcphub/jwt"
  disable_read = true
  data_json_wo = jsonencode({
    jwtSecret = ephemeral.random_password.jwt_secret.result
  })
  data_json_wo_version = local.secret_versions.jwt
}

resource "vault_kv_secret_v2" "better_auth" {
  mount        = var.applications_mount_path
  name         = "mcphub/better-auth"
  disable_read = true
  data_json_wo = jsonencode({
    betterAuthSecret = ephemeral.random_password.better_auth_secret.result
  })
  data_json_wo_version = local.secret_versions.better_auth
}

resource "vault_kv_secret_v2" "credential_encryption" {
  mount        = var.applications_mount_path
  name         = "mcphub/credential-encryption"
  disable_read = true
  data_json_wo = jsonencode({
    credentialEncryptionKey = ephemeral.random_bytes.credential_encryption_key.base64
  })
  data_json_wo_version = local.secret_versions.credential_encryption
}

resource "vault_kv_secret_v2" "admin" {
  mount        = var.applications_mount_path
  name         = "mcphub/admin"
  disable_read = true
  data_json_wo = jsonencode({
    adminPassword = ephemeral.random_password.admin_password.result
  })
  data_json_wo_version = local.secret_versions.admin
}

resource "vault_kv_secret_v2" "backup" {
  mount        = var.applications_mount_path
  name         = "mcphub/backup"
  disable_read = true
  data_json_wo = jsonencode({
    resticPassword = ephemeral.random_password.restic_password.result
  })
  data_json_wo_version = local.secret_versions.backup
}
