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
