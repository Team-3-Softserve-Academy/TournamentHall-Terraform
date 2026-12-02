variable "region" {
  type    = string
  default = "us-east-1"
}

variable "source_ami" {
  type    = string
  default = "ami-02fffd5f990bcc920"
}

variable "instance_type" {
  type    = string
  default = "c7i-flex.large"
}

variable "ssh_username" {
  type = string
  default = "ubuntu"
}