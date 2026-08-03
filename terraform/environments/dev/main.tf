terraform {
  required_version = ">= 1.15"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "tfstate-349865002956-aws-platform-eng"
    key            = "dev/vpc/terraform.tfstate"
    region         = "eu-north-1"
    use_lockfile = true
    encrypt = true
  }
}

provider "aws" {
  region = "eu-north-1"
}

module "vpc" {
  source = "../../modules/vpc"
}