output "workload_vm_ids" {
  value = {
    for name, vm in module.k3s_vm :
    name => vm.vm_id
  }
}

output "git_deploy_public_key" {
  value = module.git_deploy_key.public_key
}

output "ssm_paths" {
  value = {
    ssh_private_key                = module.ssh_key.ssm_path
    git_deploy_private_key         = module.git_deploy_key.ssm_path
    git_deploy_public_key          = module.git_deploy_key.ssm_public_key_path
    openbao_unseal_key             = aws_ssm_parameter.openbao_unseal_key.name
    dex_github_oauth_client_secret = aws_ssm_parameter.dex_github_oauth_client_secret.name
    dex_client_secret_parameters   = { for key, parameter in aws_ssm_parameter.dex_client_secret : key => parameter.name }
    oauth2_proxy_cookie_secret     = aws_ssm_parameter.oauth2_proxy_cookie_secret.name
    cloudflare_tunnel_token        = aws_ssm_parameter.cloudflare_tunnel_token.name
    crowdsec_traefik_bouncer_key   = aws_ssm_parameter.crowdsec_traefik_bouncer_key.name
    grafana_admin_password         = aws_ssm_parameter.grafana_admin_password.name
  }
}

output "cloudflare_tunnel_target" {
  description = "DNS target for public hostnames routed through the workload cluster tunnel"
  value       = "${cloudflare_zero_trust_tunnel_cloudflared.lz_k3s.id}.cfargotunnel.com"
}

output "lz_k3s_external_secrets_workload_role_arn" {
  description = "IAM role ARN used by External Secrets to read LZ K3s SSM parameters."
  value       = aws_iam_role.external_secrets.arn
}

output "lz_k3s_openbao_workload_role_arn" {
  description = "IAM role ARN used by OpenBao bootstrap to read its SSM parameters."
  value       = aws_iam_role.openbao.arn
}
