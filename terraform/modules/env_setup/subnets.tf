resource "aws_subnet" "frontend" {
  count = length(var.frontend_subnets)

  vpc_id                  = aws_vpc.application.id
  cidr_block              = var.frontend_subnets[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-frontend-${count.index + 1}-${var.environment}"
  })
}

resource "aws_subnet" "backend" {
  count = length(var.backend_subnets)

  vpc_id            = aws_vpc.application.id
  cidr_block        = var.backend_subnets[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-backend-${count.index + 1}-${var.environment}"
  })
}

resource "aws_subnet" "database" {
  count = length(var.database_subnets)

  vpc_id            = aws_vpc.application.id
  cidr_block        = var.database_subnets[count.index]
  availability_zone = var.availability_zones[0]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-database-${count.index + 1}-${var.environment}"
  })
}

resource "aws_subnet" "consul" {
  count = length(var.consul_subnets)

  vpc_id            = aws_vpc.application.id
  cidr_block        = var.consul_subnets[count.index]
  availability_zone = var.availability_zones[1]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-sbn-consul-${count.index + 1}-${var.environment}"
  })
}
