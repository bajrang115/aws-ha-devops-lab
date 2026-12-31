variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "key_name" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "allowed_ssh_cidr" {
  type = string
}

variable "instance_count" {
  type    = number
  default = 4
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
