provider "aws" {
    region = "ap-south-1"
}

data "aws_ami" "instance" {
 most_recent = true
 owners = ["amazon"]
}

output "aws_ami" {
 value = data.aws_ami.instance.id
}

#for creating ec2 instance using the above given ami

resource "aws_instance" "myserver1" {
  ami           = data.aws_ami.instance.id
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform-EC2"
  }
}

