variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone where resources will be deployed"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block of the public subnet"
  type        = string
}

variable "jenkins_subnet_cidr" {
  description = "CIDR block of the jenkins subnet"
  type        = string
}

variable "jenkins_ami_id" {
  description = "AMI id from which to launch jenkins instance"
  type        = string
}

variable "name_prefix" {
  description = "Prefix added to each of the module's resources"
  type        = string
}
