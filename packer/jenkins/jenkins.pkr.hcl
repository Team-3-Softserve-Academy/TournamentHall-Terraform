packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

locals {
  ami_name_prefix = "tournament-hall-jenkins"
  timestamp = regex_replace(timestamp(), "[- TZ:]", "")
}

source "amazon-ebs" "jenkins" {
  ami_name = "${local.ami_name_prefix}-${local.timestamp}"

  instance_type = var.instance_type
  region        = var.region

  source_ami    = var.source_ami
  
  ssh_username  = var.ssh_username

  tags = {
    Name = "${local.ami_name_prefix}"
  }
}

build {
  sources = ["source.amazon-ebs.jenkins"]

  provisioner "shell" {
    script = "dependencies.sh"
  }
}