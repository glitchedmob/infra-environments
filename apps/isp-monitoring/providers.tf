provider "vault" {
  address         = "https://${var.openbao_host}"
  skip_tls_verify = true
}
