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

variable "proxmox_nodes" {
  type = list(string)
}
