terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "tournament-hall-terraform-state"
    key          = "tournament-hall/env_setup.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

data "terraform_remote_state" "jenkins" {
  backend = "s3"

  config = {
    bucket = "tournament-hall-terraform-state"
    key    = "tournament-hall/jenkins_setup.tfstate"
    region = "us-east-1"
  }
}

module "env_setup_dev" {
  source = "../modules/env_setup"

  environment = var.environment

  vpc_cidr          = "10.128.0.0/16"
  availability_zone = var.availability_zone

  name_prefix = "tournament-hall"

  jenkins_vpc_id         = data.terraform_remote_state.jenkins.outputs.vpc_id
  jenkins_vpc_cidr       = data.terraform_remote_state.jenkins.outputs.vpc_cidr
  jenkins_route_table_id = data.terraform_remote_state.jenkins.outputs.jenkins_route_table_id

  frontend_subnets = [
    "10.128.1.0/24",
    "10.128.2.0/24"
  ]

  backend_subnets = [
    "10.128.16.0/24",
    "10.128.17.0/24"
  ]

  database_subnets = [
    "10.128.32.0/24"
  ]

  consul_subnets = [
    "10.128.48.0/24"
  ]

  common_tags = {
    Project   = "tournament-hall"
    ManagedBy = "terraform"
  }
}
