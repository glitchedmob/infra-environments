variable "cloudflare_lz_api_token" {
  description = "Cloudflare API token with DNS edit and Tunnel read permissions"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "aws_region" {
  description = "AWS region containing the SES identity"
  type        = string
  default     = "us-east-2"
}

variable "public_edge_target" {
  description = "Target hostname for services routed through the public edge"
  type        = string
}

variable "zone_name" {
  type = string
}

variable "comment" {
  description = "Comment applied to managed DNS records"
  type        = string
}

variable "k3s_tunnel_name" {
  type = string
}

variable "netlify_apex" {
  type = string
}

variable "netlify_target" {
  type = string
}
