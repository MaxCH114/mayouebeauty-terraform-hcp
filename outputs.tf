output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "s3_bucket_name" {
  description = "MayoueBeauty S3 bucket name"
  value       = aws_s3_bucket.mayouebeauty.bucket
}


output "s3_bucket_arn" {
  description = "ARN of the MayoueBeauty S3 bucket"
  value       = aws_s3_bucket.mayouebeauty.arn
}