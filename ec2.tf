provider "aws" {}

variable "region" {
 description ="Value of region"
 type = string
 default = "ap-south-1"
}

output "instance_public_ip" {
 value = aws_instance.myserver1.public_ip
}




resource "aws_instance" "myserver1" {
  ami           = "ami-01a00762f46d584a1"
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform-EC2"
  }
}