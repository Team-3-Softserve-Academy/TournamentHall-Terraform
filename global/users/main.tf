terraform {
  backend "s3" {
    bucket       = "terraform-state-bucket-12593"
    key          = "users.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

resource "aws_iam_group" "devops" {
  name = var.group_name
}
