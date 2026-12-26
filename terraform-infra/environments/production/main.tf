module "s3" {
  source = "../../modules/s3"

  environment             = "production"
  vc_frontend_bucket_name = "vc-frontend-bucket"
}

module "cloudfront" {
  source = "../../modules/cloudfront"

  environment = "production"

  vc_frontend_bucket_name  = module.s3.vc_frontend_bucket_name
  bucket_id                = module.s3.vc_frontend_bucket_id
  bucket_arn               = module.s3.vc_frontend_bucket_arn

  bucket_regional_domain_name = module.s3.vc_frontend_bucket_regional_domain_name

  price_class = "PriceClass_200"
}


module "ec2" {
  source = "../../modules/ec2"

  environment           = "production"
  backend_instance_name = "vc-backend"

  ami_id        = "ami-051e7e5ff9c53105f"
  instance_type = "t3.micro"
  key_name      = "sharvari"

  backend_port     = 3002
  my_ip            = "0.0.0.0/0"
  root_volume_size = 8
}
