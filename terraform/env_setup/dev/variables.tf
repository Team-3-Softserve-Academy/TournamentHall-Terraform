variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone where resources will be deployed"
  type        = string
}
