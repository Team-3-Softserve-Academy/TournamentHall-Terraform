resource "aws_vpc_peering_connection" "app_to_jenkins" {
  vpc_id      = aws_vpc.application.id
  peer_vpc_id = var.jenkins_vpc_id

  auto_accept = true

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name = "${var.name_prefix}-jenkins-vpc-peering-${var.environment}"
  }
}

resource "aws_route" "jenkins_to_app" {
  route_table_id            = var.jenkins_route_table_id
  destination_cidr_block    = aws_vpc.application.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.app_to_jenkins.id
}

resource "aws_route" "frontend_to_jenkins" {
  route_table_id            = aws_route_table.frontend.id
  destination_cidr_block    = var.jenkins_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.app_to_jenkins.id
}

resource "aws_route" "backend_to_jenkins" {
  count = length(aws_route_table.backend)

  route_table_id            = aws_route_table.backend[count.index].id
  destination_cidr_block    = var.jenkins_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.app_to_jenkins.id
}

resource "aws_route" "database_to_jenkins" {
  count = length(aws_route_table.database)

  route_table_id            = aws_route_table.database[count.index].id
  destination_cidr_block    = var.jenkins_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.app_to_jenkins.id
}

resource "aws_route" "consul_to_jenkins" {
  count = length(aws_route_table.consul)

  route_table_id            = aws_route_table.consul[count.index].id
  destination_cidr_block    = var.jenkins_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.app_to_jenkins.id
}
