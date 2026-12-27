variable "aws_region" {
  description = "AWS region for SSM parameters"
  type        = string
  default     = "us-east-2"
}

variable "uptimekuma_endpoint" {
  description = "Uptime Kuma endpoint URL"
  type        = string
  default     = "https://uptime.levizitting.com"
}

variable "uptimekuma_username" {
  description = "Uptime Kuma username"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "uptimekuma_password" {
  description = "Uptime Kuma password"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "proxmox_nodes" {
  type = list(string)
}
