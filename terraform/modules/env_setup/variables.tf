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

variable "common_tags" {
  description = "Common tags applied to all VPC resources"
  type        = map(string)
}
