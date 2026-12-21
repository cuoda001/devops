resource "aws_s3_bucket" "remote_s3" {
  bucket = "navneet-aws-s3-bucket"
  tags = {
    Name = "navneet-aws-s3-bucket"
  }
}
