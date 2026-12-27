module "ssh_key" {
  source               = "git::https://github.com/glitchedmob/infra-shared.git//src/tf/modules/ssh-key?ref=1d8a98b165734109a220862595a37c9abfce8d0e"
  name                 = "infra-vm-workloads"
  key_version          = 1
  ssm_private_key_path = "${var.ssm_key_prefix}/ssh-private-key"
}

module "git_deploy_key" {
  source               = "git::https://github.com/glitchedmob/infra-shared.git//src/tf/modules/ssh-key?ref=1d8a98b165734109a220862595a37c9abfce8d0e"
  name                 = "infra-vm-workloads"
  key_version          = 1
  ssm_private_key_path = "${var.ssm_key_prefix}/git-deploy-private-key"
  ssm_public_key_path  = "${var.ssm_key_prefix}/git-deploy-public-key"
}

ephemeral "random_bytes" "openbao_unseal" {
  length = 32
}

resource "aws_ssm_parameter" "openbao_unseal_key" {
  name             = "${var.ssm_key_prefix}/openbao-unseal-key"
  type             = "SecureString"
  value_wo         = ephemeral.random_bytes.openbao_unseal.base64
  value_wo_version = 1
}

resource "aws_ssm_parameter" "dex_github_oauth_client_secret" {
  name             = "${var.ssm_key_prefix}/dex-github-oauth-client-secret"
  type             = "SecureString"
  value_wo         = "CHANGEME"
  value_wo_version = 1
}

ephemeral "random_password" "dex_client" {
  for_each = var.dex_client_secret_paths
  length   = 40
  special  = false
}

resource "aws_ssm_parameter" "dex_client_secret" {
  for_each = var.dex_client_secret_paths

  name             = each.value
  type             = "SecureString"
  value_wo         = ephemeral.random_password.dex_client[each.key].result
  value_wo_version = 1

  lifecycle { prevent_destroy = true }
}

ephemeral "random_password" "oauth2_proxy_cookie" {
  length  = 32
  special = false
}

resource "aws_ssm_parameter" "oauth2_proxy_cookie_secret" {
  name             = "${var.ssm_key_prefix}/oauth2-proxy-cookie-secret"
  type             = "SecureString"
  value_wo         = ephemeral.random_password.oauth2_proxy_cookie.result
  value_wo_version = 1
}
