output "vpc_id" {
  description = "Jenkins VPC ID"
  value       = aws_vpc.jenkins.id
}

output "vpc_cidr" {
  description = "Jenkins VPC CIDR block"
  value       = aws_vpc.jenkins.cidr_block
}

output "jenkins_route_table_id" {
  description = "ID of the Jenkins route table"
  value       = aws_route_table.jenkins.id
}

output "jenkins_security_group_id" {
  description = "ID of the jenkins instance security group"
  value       = aws_security_group.jenkins.id
}
