


resource "aws_s3_bucket" "my_bucket" {
  bucket = "${var.env}-infra-s3-bucket"

  tags = {
    Name        = "${var.env}-infra-s3-bucket"
    Environment = var.env
  }
}