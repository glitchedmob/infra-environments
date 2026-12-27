variable "aws_region" {
  description = "AWS region containing the SES identity"
  type        = string
  default     = "us-east-2"
}

variable "public_edge_target" {
  description = "Target hostname for services routed through the public edge"
  type        = string
  default     = "public-edge.levizitting.com"
}

variable "zone_name" {
  type = string
}

variable "comment" {
  description = "Comment applied to managed DNS records"
  type        = string
}
