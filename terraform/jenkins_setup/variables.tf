variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for deploying resources"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "jenkins_subnet_cidr" {
  description = "CIDR block for the Jenkins subnet"
  type        = string
}

variable "jenkins_ami_id" {
  description = "AMI ID used to launch the Jenkins instance"
  type        = string
}

variable "name_prefix" {
  description = "Prefix used in resource names"
  type        = string
}
