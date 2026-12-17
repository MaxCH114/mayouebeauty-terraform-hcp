output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "s3_bucket_name" {
  description = "MayoueBeauty S3 bucket name"
  value       = aws_s3_bucket.mayouebeauty.bucket
}


