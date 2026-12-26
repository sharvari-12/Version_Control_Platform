output "vc_frontend_bucket_id" {
  description = "Frontend S3 bucket ID"
  value       = aws_s3_bucket.vc_frontend_bucket.id
}

output "vc_frontend_bucket_arn" {
  description = "Frontend S3 bucket ARN"
  value       = aws_s3_bucket.vc_frontend_bucket.arn
}

output "vc_frontend_bucket_name" {
  description = "Frontend S3 bucket name"
  value       = aws_s3_bucket.vc_frontend_bucket.bucket
}

output "vc_frontend_bucket_regional_domain_name" {
  description = "Regional domain name of frontend S3 bucket"
  value       = aws_s3_bucket.vc_frontend_bucket.bucket_regional_domain_name
}
