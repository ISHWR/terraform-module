resource "aws_s3_bucket" "my_bucket" {
  bucket = "${var.my_environment}-${var.bucket_name}"
}
