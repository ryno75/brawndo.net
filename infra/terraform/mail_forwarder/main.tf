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
    key          = "mail_forwarder/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-west-2"

  default_tags {
    tags = {
      Module    = "mail_forwarder"
      CreatedBy = "Terraform"
      Project   = "brawndo.net"
    }
  }
}

module "mail_forwarder" {
  source = "github.com/ryno75/tfm_aws_mail_forwarder"

  domains = {
    "brawndo.net" = {
      zone_id                   = "Z3DVY16K8L83U4"
      address_map               = { "ryan@brawndo.net" = ["ryno75@gmail.com"] }
      forwarding_sender_address = "ryan@brawndo.net"
    }
    "westernskies.farm" = {
      address_map               = { "ryan@westernskies.farm" = ["ryno75@gmail.com"] }
      forwarding_sender_address = "ryan@westernskies.farm"
    }
  }
}
