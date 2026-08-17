provider "aws" {
  region = "ap-south-1"
}

terraform {
  backend "s3" {
    bucket = "buggiket-897866"
    key    = "dev/terraform.tf"
    region = "ap-south-1"
  }
}

resource "aws_instance" "myserver1" {
  ami           = "ami-0e38835daf6b8a2b9" 
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform-EC2"
  }
}
