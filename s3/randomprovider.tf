provider "aws" {
 region = "ap-south-1"
}

resource "random_id" "rand_id" {
 byte_length = 8
}

resource "aws_s3_bucket" "mybucket" {
 bucket ="harshvardhan-demo-bucket-${random_id.rand_id.hex}"
}

resource "aws_s3_object" "myobject" {
 bucket = aws_s3_bucket.mybucket.bucket
 source = "./myfile.txt"
 key = "mydata.txt"
}

output "name" {
 value = random_id.rand_id.hex
}