variable "availability_zone" {
  description = "Availability zone where resources will be deployed"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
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
  description = "Map of frontend subnet CIDR blocks keyed by subnet name"
  type        = map(string)
}

variable "backend_subnets" {
  description = "Map of backend subnet CIDR blocks keyed by subnet name"
  type        = map(string)
}

variable "database_subnets" {
  description = "Map of database subnet CIDR blocks keyed by subnet name"
  type        = map(string)
}

variable "consul_subnets" {
  description = "Map of consul subnet CIDR blocks keyed by subnet name"
  type        = map(string)
}

variable "common_tags" {
  description = "Common tags applied to all VPC resources"
  type        = map(string)
}
