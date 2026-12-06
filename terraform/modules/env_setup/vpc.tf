resource "aws_vpc" "application" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-vpc-${var.environment}"
  })
}

resource "aws_internet_gateway" "application" {
  vpc_id = aws_vpc.application.id

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-igw-${var.environment}"
  })
}

resource "aws_eip" "application" {
  domain = "vpc"

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-eip-${var.environment}"
  })
}

resource "aws_nat_gateway" "application" {
  subnet_id     = aws_subnet.frontend[0].id
  allocation_id = aws_eip.application.id

  depends_on = [aws_internet_gateway.application]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-ngw-${var.environment}"
  })
}

resource "aws_subnet" "frontend" {
  count = length(var.frontend_subnets)

  vpc_id                  = aws_vpc.application.id
  cidr_block              = var.frontend_subnets[count.index]
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-frontend-${count.index + 1}-${var.environment}"
  })
}

resource "aws_subnet" "backend" {
  count = length(var.backend_subnets)

  vpc_id            = aws_vpc.application.id
  cidr_block        = var.backend_subnets[count.index]
  availability_zone = var.availability_zone

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-backend-${count.index + 1}-${var.environment}"
  })
}

resource "aws_subnet" "database" {
  count = length(var.database_subnets)

  vpc_id            = aws_vpc.application.id
  cidr_block        = var.database_subnets[count.index]
  availability_zone = var.availability_zone

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-database-${count.index + 1}-${var.environment}"
  })
}

resource "aws_subnet" "consul" {
  count = length(var.consul_subnets)

  vpc_id            = aws_vpc.application.id
  cidr_block        = var.consul_subnets[count.index]
  availability_zone = var.availability_zone

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-consul-${count.index + 1}-${var.environment}"
  })
}
