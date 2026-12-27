variable "openbao_host" {
  description = "OpenBao API hostname"
  type        = string
  default     = "secrets.levizitting.com"
}

variable "openbao_token" {
  description = "OpenBao authentication token"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "applications_mount_path" {
  description = "Path of the shared OpenBao application secrets mount"
  type        = string
}

variable "kubernetes_auth_path" {
  description = "Path of the OpenBao Kubernetes authentication backend"
  type        = string
}
