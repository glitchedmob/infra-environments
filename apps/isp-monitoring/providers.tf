provider "vault" {
  address         = "https://${var.openbao_host}"
  token           = var.openbao_token
  skip_tls_verify = true
}
