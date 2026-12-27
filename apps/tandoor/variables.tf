variable "openbao_host" {
  description = "OpenBao API hostname"
  type        = string
  default     = "secrets.levizitting.com"
}

variable "applications_mount_path" {
  description = "Path of the shared OpenBao application secrets mount"
  type        = string
}
