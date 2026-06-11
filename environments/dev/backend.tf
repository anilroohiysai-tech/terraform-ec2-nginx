terraform {
  backend "s3" {
    bucket = "terraform-state-bucket"
    key    = "dev/ec2-nginx.tfstate"
    region = "ap-south-1"
  }
}
