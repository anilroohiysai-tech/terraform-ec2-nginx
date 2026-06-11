terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "ec2_nginx" {

  source = "../../modules/ec2-nginx"

  ami_id        = "ami-0db56f446d44f2f09"
  instance_type = "t2.micro"
  key_name      = "anilppk"
}

