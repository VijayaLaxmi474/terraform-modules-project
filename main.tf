provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
}

module "ec2" {
  source        = "./modules/ec2"
  ami_id        = "ami-0abcdef"
  instance_type = "t2.micro"
  subnet_id     = "subnet-12345"
}
