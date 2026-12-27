resource "vault_policy" "secrets" {
  name   = "erpnext-secrets"
  policy = <<-EOT
    path "auth/token/lookup-self" {
      capabilities = ["read"]
    }

    path "auth/token/renew-self" {
      capabilities = ["update"]
    }

    path "${var.applications_mount_path}/data/erpnext/*" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_kubernetes_auth_backend_role" "secrets" {
  backend                          = var.kubernetes_auth_path
  role_name                        = "erpnext-secrets"
  bound_service_account_names      = ["erpnext-secrets"]
  bound_service_account_namespaces = ["erpnext"]
  token_policies                   = [vault_policy.secrets.name]
  token_no_default_policy          = true
  token_ttl                        = 900
  token_max_ttl                    = 900
}

resource "vault_kv_secret_v2" "oidc" {
  mount        = var.applications_mount_path
  name         = "erpnext/oidc"
  disable_read = true
  data_json_wo = jsonencode({
    clientId     = zitadel_application_oidc.erpnext.client_id
    clientSecret = one(ephemeral.zitadel_application_oidc_client_secret.erpnext[*].client_secret)
    issuerUrl    = "https://${var.zitadel_domain}"
  })
  data_json_wo_version = local.secret_versions.oidc
}

resource "vault_kv_secret_v2" "runtime" {
  mount        = var.applications_mount_path
  name         = "erpnext/runtime"
  disable_read = true
  data_json_wo = jsonencode({
    adminPassword = ephemeral.random_password.admin_password.result
    # Fernet requires URL-safe base64 of exactly 32 bytes, including padding.
    encryptionKey = replace(replace(ephemeral.random_bytes.encryption_key.base64, "+", "-"), "/", "_")
  })
  data_json_wo_version = local.secret_versions.runtime
}

resource "vault_kv_secret_v2" "database" {
  mount        = var.applications_mount_path
  name         = "erpnext/database"
  disable_read = true
  data_json_wo = jsonencode({
    rootPassword = ephemeral.random_password.database_root_password.result
    password     = ephemeral.random_password.database_password.result
  })
  data_json_wo_version = local.secret_versions.database
}

resource "vault_kv_secret_v2" "backup" {
  mount        = var.applications_mount_path
  name         = "erpnext/backup"
  disable_read = true
  data_json_wo = jsonencode({
    resticPassword = ephemeral.random_password.restic_password.result
  })
  data_json_wo_version = local.secret_versions.backup
}
