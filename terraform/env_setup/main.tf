terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "tournament-hall-tfstate"
    key          = "tournament-hall/env_setup.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region
}

data "terraform_remote_state" "jenkins" {
  backend = "s3"

  config = {
    bucket = "tournament-hall-tfstate"
    key    = "tournament-hall/jenkins_setup.tfstate"
    region = "eu-north-1"
  }
}
