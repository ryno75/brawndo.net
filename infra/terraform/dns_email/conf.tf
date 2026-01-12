terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "net.brawndo.terraform"
    key          = "dns_email/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}

# Provider configuration (can be overridden by parent module)
provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Module      = "dns_email"
      CreatedBy   = "Terraform"
      Project     = "brawndo.net"
    }
  }
}
