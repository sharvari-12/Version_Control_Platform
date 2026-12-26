output "frontend_bucket_id" {
  value = module.s3.vc_frontend_bucket_id
}

output "frontend_bucket_name" {
  value = module.s3.vc_frontend_bucket_name
}

output "frontend_bucket_arn" {
  value = module.s3.vc_frontend_bucket_arn
}

output "cloudfront_distribution_id" {
  value = module.cloudfront.cloudfront_distribution_id
}

output "cloudfront_domain_name" {
  value = module.cloudfront.cloudfront_distribution_domain_name
}

output "cloudfront_distribution_arn" {
  value = module.cloudfront.cloudfront_distribution_arn
}

output "backend_instance_id" {
  value = module.ec2.backend_instance_id
}

output "backend_public_ip" {
  value = module.ec2.backend_public_ip
}

output "backend_public_dns" {
  value = module.ec2.backend_public_dns
}

output "backend_security_group_id" {
  value = module.ec2.backend_security_group_id
}

output "backend_availability_zone" {
  value = module.ec2.backend_availability_zone
}
