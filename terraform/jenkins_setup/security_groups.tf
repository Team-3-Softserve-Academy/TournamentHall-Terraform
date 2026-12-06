resource "aws_security_group" "jenkins" {
  name        = "${var.name_prefix}-sg-${local.name_suffix}"
  description = "Security group for Jenkins instances"
  vpc_id      = aws_vpc.jenkins.id

  tags = {
    Name = "${var.name_prefix}-sg-${local.name_suffix}"
  }
}

resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.jenkins.id

  description = "Allow all outbound traffic"

  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}
