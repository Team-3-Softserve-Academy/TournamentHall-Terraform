output "instance_profile_name" {
  description = "SSM instance profile name"
  value       = aws_iam_instance_profile.this.name
}

output "instance_profile_arn" {
  description = "SSM instance profile ARN"
  value       = aws_iam_instance_profile.this.arn
}