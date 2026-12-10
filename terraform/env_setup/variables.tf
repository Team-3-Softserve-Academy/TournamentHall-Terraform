variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones where resources will be deployed"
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
