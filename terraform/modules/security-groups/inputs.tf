variable "vpc_id" {
  description = "ID of preconfigured VPC"
}

variable "ssh_allowed_cidr_blocks" {
  description = "CIDR blocks allowed to SSH to EKS workers (defaults to the VPC CIDR only)"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}
