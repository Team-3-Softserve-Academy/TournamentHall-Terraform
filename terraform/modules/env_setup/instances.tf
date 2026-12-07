resource "aws_instance" "web" {
  count = length(aws_subnet.frontend)

  ami                  = var.web_instance_ami_id
  instance_type        = "t3.small"
  iam_instance_profile = local.ssm_instance_profile

  availability_zone = var.availability_zone
  subnet_id         = aws_subnet.frontend[count.index].id

  vpc_security_group_ids = [
    aws_security_group.web.id,
    aws_security_group.internal.id
  ]

  tags = {
    Name = "${var.name_prefix}-instance-web-${count.index + 1}-${var.environment}"
    Role = "web"
  }
}

resource "aws_eip_association" "web" {
  count = length(aws_instance.web)

  allocation_id = var.web_eip_allocation_ids[count.index]
  instance_id   = aws_instance.web[count.index].id
}

resource "aws_instance" "application" {
  count = length(aws_subnet.backend)

  ami                  = var.app_instance_ami_id
  instance_type        = "t3.small"
  iam_instance_profile = local.ssm_instance_profile

  availability_zone = var.availability_zone
  subnet_id         = aws_subnet.backend[count.index].id

  vpc_security_group_ids = [aws_security_group.internal.id]

  tags = {
    Name = "${var.name_prefix}-instance-app-${count.index + 1}-${var.environment}"
    Role = "application"
  }
}

resource "aws_instance" "database" {
  count = length(aws_subnet.database)

  ami                  = var.database_instance_ami_id
  instance_type        = "t3.small"
  iam_instance_profile = local.ssm_instance_profile

  availability_zone = var.availability_zone
  subnet_id         = aws_subnet.database[count.index].id

  vpc_security_group_ids = [aws_security_group.internal.id]

  tags = {
    Name = "${var.name_prefix}-instance-db-${count.index + 1}-${var.environment}"
    Role = "database"
  }
}

resource "aws_instance" "consul" {
  count = length(aws_subnet.consul)

  ami                  = var.consul_instance_ami_id
  instance_type        = "t3.small"
  iam_instance_profile = local.ssm_instance_profile

  subnet_id         = aws_subnet.consul[count.index].id
  private_ip        = var.consul_server_ips[count.index]
  availability_zone = var.availability_zone

  vpc_security_group_ids = [aws_security_group.internal.id]

  tags = {
    Name = "${var.name_prefix}-instance-consul-${count.index + 1}-${var.environment}"
    Role = "consul"
  }
}
