provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  azs      = ["ap-south-1a", "ap-south-1b"]
}

module "ec2" {
  source           = "./modules/ec2"
  vpc_id           = module.vpc.vpc_id
  subnet_ids       = module.vpc.subnet_ids
  key_name         = var.key_name
  ami_id           = var.ami_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
  instance_count   = 3
  instance_type    = "t3.micro"
}
