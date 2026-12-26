terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "sb-prod-tfstate-s3bucket"
    key            = "terraform.tfstate" #This is path or filename inside the bucket where the state file will be stored
    region         = "ap-southeast-2"
    dynamodb_table = "terraform-state-dynamodb-table"
    profile = "terraform-user"
  }
}




