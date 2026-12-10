variable "availability_zones" {
  description = "Availability zones where resources will be deployed"
  type        = list(string)
}

variable "vpc_cidr" {
  description = "CIDR block for the application VPC"
  type        = string
}

variable "jenkins_route_table_id" {
  description = "ID of the Jenkins VPC route table"
  type        = string
}

variable "jenkins_vpc_id" {
  description = "ID of the Jenkins VPC"
  type        = string
}

variable "jenkins_vpc_cidr" {
  description = "CIDR block of the Jenkins VPC"
  type        = string
}

variable "name_prefix" {
  description = "Prefix used in resource names"
  type        = string
}

variable "environment" {
  description = "Name of the deployment environment"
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
  description = "Private IP addresses assigned to Consul servers"
  type        = list(string)
}

variable "web_eip_allocation_ids" {
  description = "Allocation IDs of Elastic IPs assigned to web instances"
  type        = list(string)
}

variable "web_instance_ami_id" {
  description = "AMI ID used to launch web instances"
  type        = string
}

variable "app_instance_ami_id" {
  description = "AMI ID used to launch application instances"
  type        = string
}

variable "database_instance_ami_id" {
  description = "AMI ID used to launch database instances"
  type        = string
}

variable "consul_instance_ami_id" {
  description = "AMI ID used to launch Consul instances"
  type        = string
}

variable "jenkins_security_group_id" {
  description = "ID of the Jenkins instance security group"
  type        = string
}

variable "common_tags" {
  description = "Tags applied to all resources"
  type        = map(string)
}
