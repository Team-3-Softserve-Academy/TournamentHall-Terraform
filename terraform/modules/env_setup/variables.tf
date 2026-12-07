variable "availability_zone" {
  description = "Availability zone where resources will be deployed"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "jenkins_route_table_id" {
  description = "ID of the Jenkins route table"
  type        = string
}

variable "jenkins_vpc_id" {
  description = "ID of the Jenkins VPC"
  type        = string
}

variable "jenkins_vpc_cidr" {
  description = "CIDR blokc of the Jenkins VPC"
  type        = string
}

variable "name_prefix" {
  description = "Prefix added to each of the module's resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "frontend_subnets" {
  description = "CIDR blocks for frontend subnets"
  type        = list(string)
}

variable "backend_subnets" {
  description = "CIDR blocks for backend subnets"
  type        = list(string)
}

variable "database_subnets" {
  description = "CIDR blocks for database subnets"
  type        = list(string)
}

variable "consul_subnets" {
  description = "CIDR blocks for Consul subnets"
  type        = list(string)
}

variable "consul_server_ips" {
  description = "List of private IP addresses assigned to consul servers"
  type        = list(string)
}

variable "web_eip_allocation_ids" {
  description = "List of elastic IP allocation IDs for web instances"
  type        = list(string)
}

variable "web_instance_ami_id" {
  description = "ID of the AMI image to use when launching web instances"
  type        = string
}

variable "app_instance_ami_id" {
  description = "ID of the AMI image to use when launching application instances"
  type        = string
}

variable "database_instance_ami_id" {
  description = "ID of the AMI image to use when launching database instances"
  type        = string
}

variable "consul_instance_ami_id" {
  description = "ID of the AMI image to use when launching consul instances"
  type        = string
}

variable "jenkins_security_group_id" {
  description = "ID of the jenkins instance security group"
  type        = string
}

variable "ssm_instance_profile" {
  description = "EC2 instance profile for session manager"
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to all VPC resources"
  type        = map(string)
}
