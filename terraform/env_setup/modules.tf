module "ssm_instance_profile" {
  source = "../modules/ssm"
}

module "env_setup_dev" {
  source = "../modules/env_setup"

  environment       = var.environment
  availability_zone = var.availability_zone

  vpc_cidr = "10.128.0.0/16"

  name_prefix = "tournament-hall"

  jenkins_vpc_id            = data.terraform_remote_state.jenkins.outputs.vpc_id
  jenkins_vpc_cidr          = data.terraform_remote_state.jenkins.outputs.vpc_cidr
  jenkins_route_table_id    = data.terraform_remote_state.jenkins.outputs.jenkins_route_table_id
  jenkins_security_group_id = data.terraform_remote_state.jenkins.outputs.jenkins_security_group_id

  web_eip_allocation_ids   = var.web_eip_allocation_ids
  web_instance_ami_id      = var.web_instance_ami_id
  app_instance_ami_id      = var.app_instance_ami_id
  database_instance_ami_id = var.database_instance_ami_id
  consul_instance_ami_id   = var.consul_instance_ami_id
  ssm_instance_profile     = module.ssm_instance_profile.instance_profile_name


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

  consul_server_ips = [
    "10.128.48.16"
  ]

  common_tags = {
    Project   = "tournament-hall"
    ManagedBy = "terraform"
  }
}
