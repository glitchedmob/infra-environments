resource "vault_mount" "applications" {
  path = var.applications_mount_path
  type = "kv"

  options = {
    version = "2"
  }
}

resource "vault_policy" "application_secrets_admin" {
  name   = "application-secrets-admin"
  policy = <<-EOT
    path "${vault_mount.applications.path}/*" {
      capabilities = ["create", "read", "update", "patch", "delete", "list"]
    }
  EOT
}
