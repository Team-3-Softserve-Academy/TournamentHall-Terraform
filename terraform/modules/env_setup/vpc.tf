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
  count  = length(var.frontend_subnets)
  domain = "vpc"

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-eip-${count.index + 1}-${var.environment}"
  })
}

resource "aws_nat_gateway" "application" {
  count = length(var.frontend_subnets)

  subnet_id     = aws_subnet.frontend[count.index].id
  allocation_id = aws_eip.application[count.index].id

  depends_on = [aws_internet_gateway.application]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-ngw-${count.index + 1}-${var.environment}"
  })
}
