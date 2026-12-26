
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vc_frontend_bucket_name" {
  description = "Frontend S3 bucket name"
  type        = string
}

variable "bucket_id" {
  description = "Frontend S3 bucket ID"
  type        = string
}

variable "bucket_arn" {
  description = "Frontend S3 bucket ARN"
  type        = string
}

variable "bucket_regional_domain_name" {
  description = "Frontend S3 bucket regional domain name"
  type        = string
}

variable "price_class" {
  description = "CloudFront distribution price class"
  type        = string
  default     = "PriceClass_200"
}
