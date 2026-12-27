variable "vultr_region" {
  description = "Vultr region for VPS"
  type        = string
  default     = "ord"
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
