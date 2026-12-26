#So for applying terraform I need a iam user who has the access to create all the resources 
#profile name is the name configured with the aws credentials 

provider "aws" {
  profile = "terraform-user" #This user has a full access 
  region = "ap-southeast-2"
}