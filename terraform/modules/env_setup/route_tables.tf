resource "aws_route_table" "frontend" {
  vpc_id = aws_vpc.application.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.application.id
  }

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-rtb-frontend-${var.environment}"
  })
}

resource "aws_route_table" "backend" {
  count  = length(var.backend_subnets)
  vpc_id = aws_vpc.application.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.application[count.index].id
  }

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-rtb-backend-${count.index + 1}-${var.environment}"
  })
}

resource "aws_route_table" "database" {
  count  = length(var.database_subnets)
  vpc_id = aws_vpc.application.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.application[count.index].id
  }

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-rtb-database-${count.index + 1}-${var.environment}"
  })
}

resource "aws_route_table" "consul" {
  count  = length(var.consul_subnets)
  vpc_id = aws_vpc.application.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.application[count.index + 1].id
  }

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-rtb-consul-${count.index + 1}-${var.environment}"
  })
}

resource "aws_route_table_association" "frontend" {
  count = length(aws_subnet.frontend)

  subnet_id      = aws_subnet.frontend[count.index].id
  route_table_id = aws_route_table.frontend.id
}

resource "aws_route_table_association" "backend" {
  count = length(aws_subnet.backend)

  subnet_id      = aws_subnet.backend[count.index].id
  route_table_id = aws_route_table.backend[count.index].id
}

resource "aws_route_table_association" "database" {
  count = length(aws_subnet.database)

  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database[count.index].id
}

resource "aws_route_table_association" "consul" {
  count = length(aws_subnet.consul)

  subnet_id      = aws_subnet.consul[count.index].id
  route_table_id = aws_route_table.consul[count.index].id
}
