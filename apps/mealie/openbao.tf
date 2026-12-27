resource "vault_policy" "secrets" {
  name   = "mealie-secrets"
  policy = <<-EOT
    path "auth/token/lookup-self" {
      capabilities = ["read"]
    }

    path "auth/token/renew-self" {
      capabilities = ["update"]
    }

    path "${var.applications_mount_path}/data/mealie/*" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_kubernetes_auth_backend_role" "secrets" {
  backend                          = var.kubernetes_auth_path
  role_name                        = "mealie-secrets"
  bound_service_account_names      = ["mealie-secrets"]
  bound_service_account_namespaces = ["mealie"]
  token_policies                   = [vault_policy.secrets.name]
  token_no_default_policy          = true
  token_ttl                        = 900
  token_max_ttl                    = 900
}

resource "vault_kv_secret_v2" "oidc" {
  # Do not publish an incomplete OIDC configuration during bootstrap.
  count = local.bootstrap_oidc_client_secret ? 0 : 1

  mount        = var.applications_mount_path
  name         = "mealie/oidc"
  disable_read = true
  data_json_wo = jsonencode({
    clientId     = zitadel_application_oidc.mealie.client_id
    clientSecret = one(ephemeral.zitadel_application_oidc_client_secret.mealie[*].client_secret)
    discoveryUrl = "https://${var.zitadel_domain}/.well-known/openid-configuration"
  })
  data_json_wo_version = local.secret_versions.oidc
}

resource "vault_kv_secret_v2" "runtime" {
  mount        = var.applications_mount_path
  name         = "mealie/runtime"
  disable_read = true
  data_json_wo = jsonencode({
    sessionSecret = ephemeral.random_password.session_secret.result
  })
  data_json_wo_version = local.secret_versions.runtime
}

resource "vault_kv_secret_v2" "backup" {
  mount        = var.applications_mount_path
  name         = "mealie/backup"
  disable_read = true
  data_json_wo = jsonencode({
    resticPassword = ephemeral.random_password.restic_password.result
  })
  data_json_wo_version = local.secret_versions.backup
}
