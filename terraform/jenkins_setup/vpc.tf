resource "aws_vpc" "jenkins" {
  cidr_block = var.vpc_cidr

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.name_prefix}-vpc-${local.name_suffix}"
  }
}

resource "aws_internet_gateway" "jenkins" {
  vpc_id = aws_vpc.jenkins.id

  tags = {
    Name = "${var.name_prefix}-igw-${local.name_suffix}"
  }
}

resource "aws_eip" "jenkins" {
  domain = "vpc"

  tags = {
    Name = "${var.name_prefix}-eip-${local.name_suffix}"
  }
}

resource "aws_nat_gateway" "jenkins" {
  subnet_id     = aws_subnet.public.id
  allocation_id = aws_eip.jenkins.id

  depends_on = [aws_internet_gateway.jenkins]

  tags = {
    Name = "${var.name_prefix}-ngw-${local.name_suffix}"
  }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.jenkins.id

  cidr_block        = var.public_subnet_cidr
  availability_zone = var.availability_zone

  tags = {
    Name = "${var.name_prefix}-sbn-public"
  }
}

resource "aws_subnet" "jenkins" {
  vpc_id = aws_vpc.jenkins.id

  cidr_block        = var.jenkins_subnet_cidr
  availability_zone = var.availability_zone

  tags = {
    Name = "${var.name_prefix}-sbn-${local.name_suffix}"
  }
}
