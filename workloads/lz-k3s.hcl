locals {
  tunnel_name    = "lz-infra-k8s-apps"
  ssm_key_prefix = "/vm-workloads/lz/infra-vm-workloads"

  dex_client_secret_paths = {
    for client in ["argocd", "argo-workflows", "grafana", "oauth2-proxy", "openbao"] :
    client => "${local.ssm_key_prefix}/dex-${client}-client-secret"
  }
}
