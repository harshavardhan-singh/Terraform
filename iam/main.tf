provider "aws" {}


resource "aws_iam_user" "devops_user1" {
  name = "king1"
}

resource "aws_iam_user" "devops_user2" {
 name = "king2"
}

resource "aws_iam_user" "devops_user3" {
 name = "king3"
}