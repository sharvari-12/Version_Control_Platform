resource "aws_s3_bucket" "vc_frontend_bucket" {
  bucket = var.vc_frontend_bucket_name

  tags = {
    Name        = var.vc_frontend_bucket_name
    Environment = var.environment
    Purpose     = "frontend-deploy"
  }
}

resource "aws_s3_bucket_public_access_block" "vc_frontend_bucket" {
  bucket = aws_s3_bucket.vc_frontend_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "vc_frontend_bucket" {
  bucket = aws_s3_bucket.vc_frontend_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "vc_frontend_bucket" {
  bucket = aws_s3_bucket.vc_frontend_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
