provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "Terraform-AWS-Learning"
      Environment = "Development"
      Owner       = "Dhinesh"
      ManagedBy   = "Terraform"
    }
  }
}