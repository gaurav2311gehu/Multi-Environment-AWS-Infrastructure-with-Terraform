resource "aws_s3_bucket" "my_bucket" {
  bucket = "${var.environment}-example-bucket"
  acl    = "private"

  tags = {
    Name        = "${var.environment}-example-bucket"
    Environment = var.environment
  }
}