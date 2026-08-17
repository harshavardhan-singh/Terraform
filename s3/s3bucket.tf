provider "aws" {
 region = "ap-south-1"
}

resource "aws_s3_bucket" "mybucket" {
 bucket ="harshvardhan-demo-bucket-2026-001"
}

resource "aws_s3_object" "myobject" {
 bucket = aws_s3_bucket.mybucket.bucket
 source = "./myfile.txt"
 key = "mydata.txt"
}