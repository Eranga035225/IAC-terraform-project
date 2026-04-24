terraform {
  backend "s3" {
    bucket = "amzn-s3-bucket-dov12345"
    key    = "terraform/backend"
    region = "us-east-1"
  }

}