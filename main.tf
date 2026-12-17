data "aws_caller_identity" "current" {}


resource "aws_s3_bucket" "mayouebeauty" {
  bucket = "mayouebeauty-hcp-demo-253490753322"

  tags = {
    Name        = "MayoueBeauty Demo Bucket"
    Environment = "Development"
    ManagedBy   = "HCP-Terraform"
  }
}

resource "aws_s3_bucket_versioning" "mayouebeauty" {
  bucket = aws_s3_bucket.mayouebeauty.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "mayouebeauty" {
  bucket = aws_s3_bucket.mayouebeauty.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "mayouebeauty" {
  bucket = aws_s3_bucket.mayouebeauty.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
