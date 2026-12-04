resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-vpc-${var.environment}"
  })
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-igw-${var.environment}"
  })
}

resource "aws_eip" "this" {
  domain = "vpc"

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-eip-${var.environment}"
  })
}

resource "aws_nat_gateway" "this" {
  subnet_id     = aws_subnet.frontend[keys(var.frontend_subnets)[0]].id
  allocation_id = aws_eip.this.id

  depends_on = [aws_internet_gateway.this]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-ngw-${var.environment}"
  })
}

resource "aws_subnet" "frontend" {
  for_each = var.frontend_subnets

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-${each.key}-${var.environment}"
  })
}

resource "aws_subnet" "backend" {
  for_each = var.backend_subnets

  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value
  availability_zone = var.availability_zone

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-${each.key}-${var.environment}"
  })
}

resource "aws_subnet" "database" {
  for_each = var.database_subnets

  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value
  availability_zone = var.availability_zone

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-${each.key}-${var.environment}"
  })
}

resource "aws_subnet" "consul" {
  for_each = var.consul_subnets

  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value
  availability_zone = var.availability_zone

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-${each.key}-${var.environment}"
  })
}
