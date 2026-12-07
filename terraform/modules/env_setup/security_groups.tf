resource "aws_security_group" "web" {
  name        = "${var.name_prefix}-sg-web-${var.environment}"
  description = "Security group for web instances"
  vpc_id      = aws_vpc.application.id

  tags = {
    Name = "${var.name_prefix}-sg-web-${var.environment}"
  }
}

resource "aws_security_group" "internal" {
  name        = "${var.name_prefix}-sg-internal-${var.environment}"
  description = "Allow communication between internal instances"
  vpc_id      = aws_vpc.application.id

  tags = {
    Name = "${var.name_prefix}-sg-internal-${var.environment}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_from_internet" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  description = "Allow HTTP traffic from the internet"
}

resource "aws_vpc_security_group_ingress_rule" "allow_https_from_internet" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTP traffic from the internet"
}

resource "aws_vpc_security_group_ingress_rule" "allow_internal_traffic" {
  security_group_id            = aws_security_group.internal.id
  referenced_security_group_id = aws_security_group.internal.id

  ip_protocol = "-1"

  description = "Allow all traffic between internal instances"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_from_jenkins" {
  security_group_id            = aws_security_group.internal.id
  referenced_security_group_id = var.jenkins_security_group_id

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"

  description = "Allow SSH access from Jenkins"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.internal.id

  description = "Allow all outbound traffic"

  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}
