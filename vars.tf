variable "region" {
  default = "us-east-1"
}


variable "zone1" {
  default = "us-east-1a"
}

variable "amiID" {
  type = map(any)
  default = {

    "us-east-1" = "ami-0fc5d935ebf8bc3bc"
  }
}

variable "webuser" {
  default = "ubuntu" #by default user is ubuntu for ubuntu images and ec2-user for amazon linux images  

}