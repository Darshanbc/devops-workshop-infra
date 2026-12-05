terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "hitoktih-workshop-tfstate"
    key          = "msis/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
    profile      = "dev-terraform"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}
