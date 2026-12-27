ephemeral "random_password" "headplane_cookie_secret" {
  length  = 32
  special = false
}

# This application secret survives node replacements; retain its existing path.
resource "aws_ssm_parameter" "headplane_cookie_secret" {
  name             = "/homelab/x86-vps-node-01/headplane-cookie-secret"
  type             = "SecureString"
  value_wo         = ephemeral.random_password.headplane_cookie_secret.result
  value_wo_version = 1
}

moved {
  from = aws_ssm_parameter.cookie_secret
  to   = aws_ssm_parameter.headplane_cookie_secret
}
