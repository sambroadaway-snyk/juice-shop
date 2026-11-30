resource "aws_security_group" "worker_group_mgmt_one" {
  name_prefix = "worker_group_mgmt_one"
  description = "SSH management access to EKS worker group one from the VPC"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from within the VPC"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = var.ssh_allowed_cidr_blocks
  }
}

resource "aws_security_group" "worker_group_mgmt_two" {
  name_prefix = "worker_group_mgmt_two"
  description = "SSH management access to EKS worker group two from the VPC"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from within the VPC"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = var.ssh_allowed_cidr_blocks
  }
}

resource "aws_security_group" "all_worker_mgmt" {
  name_prefix = "all_worker_management"
  description = "SSH management access to all EKS workers from the VPC"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from within the VPC"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = var.ssh_allowed_cidr_blocks
  }
}

resource "aws_security_group" "snyk_rds_sg" {
  name   = "snyk_demo_rds_sg"
  vpc_id = var.vpc_id

  tags = {
    Name = "snyk_demo_rds_sg"
  }

  # HTTP access from anywhere
  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # outbound internet access
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
