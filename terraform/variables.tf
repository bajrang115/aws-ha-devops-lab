variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "AWS region for deployment"
}

variable "key_name" {
  type        = string
  description = "EC2 key pair name"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instances"
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "CIDR allowed for SSH"
}
