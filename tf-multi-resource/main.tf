provider "aws" {
    region = "ap-south-1"
}

locals {
  project = "project-01"
}

resource "aws_vpc" "my-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "${local.project}-vpc"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = "10.0.${count.index}.0/24"
  count      = 2
  tags = {
    Name = "${local.project}-subnet-${count.index}"
  }
}

#Creating 4EC2 instance
resource "aws_instance" "main" {


  ami           = "ami-0e38835daf6b8a2b9"
  instance_type = "t3.micro"
  count = 4

  subnet_id = element(aws_subnet.main[*].id, count.index % length(aws_subnet.main))

  tags = {
    Name = "${local.project}-instance-${count.index}"
  }
}


output "aws_subnet_id" {
 value = aws_subnet.main[1].id
}