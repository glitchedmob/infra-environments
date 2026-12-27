variable "vultr_api_token" {
  description = "Vultr API token"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "vultr_region" {
  description = "Vultr region for VPS"
  type        = string
  default     = "ord"
}

variable "cloudflare_lz_api_token" {
  description = "Cloudflare API token"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "aws_region" {
  type    = string
  default = "us-east-2"
}

variable "public_edge_b2_application_key_id" {
  description = "Backblaze B2 application key ID for Terraform bucket management"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "public_edge_b2_application_key" {
  description = "Backblaze B2 application key for Terraform bucket management"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "edge" {
  type = object({
    zone           = string
    node           = string
    headscale_name = string
    target         = string
  })
}
