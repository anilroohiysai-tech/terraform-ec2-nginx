terraform {
  backend "s3" {
    bucket = "tfstateanilyash"
    key    = "dev/ec2-nginx.tfstate"
    region = "ap-south-1"
  }
}
