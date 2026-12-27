variable "aws_region" {
  description = "AWS region for SSM parameters"
  type        = string
  default     = "us-east-2"
}

variable "headscale_host" {
  description = "Headscale hostname"
  type        = string
}

variable "headscale_api_key" {
  description = "Headscale API key"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "management_route" {
  type = string
}

variable "lz_workload_cidr" {
  type = string
}

variable "sgfdevs_workload_cidr" {
  type = string
}

variable "proxmox_nodes" {
  type = list(string)
}

variable "infra_public_edge_node" {
  type = string
}
