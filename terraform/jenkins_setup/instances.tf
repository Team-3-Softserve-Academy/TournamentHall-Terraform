resource "aws_instance" "jenkins" {
  ami           = var.jenkins_ami_id
  instance_type = "c7i-flex.large"

  subnet_id              = aws_subnet.jenkins.id
  vpc_security_group_ids = [aws_security_group.jenkins.id]

  iam_instance_profile = aws_iam_instance_profile.ec2_jenkins.name

  tags = {
    Name = "${var.name_prefix}-instance-${local.name_suffix}"
  }

  lifecycle {
    prevent_destroy = true
  }
}
