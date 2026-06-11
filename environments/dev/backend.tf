terraform {
  backend "s3" {
    bucket = "terraform-state-bucket-anil-123"
    key    = "dev/ec2-nginx.tfstate"
    region = "ap-south-1"
  }
}
