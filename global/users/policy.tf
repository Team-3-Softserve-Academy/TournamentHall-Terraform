resource "aws_iam_policy" "assume_terraform_role" {
  name = "assume-terraform-state-role"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "sts:AssumeRole"
      ]

      Resource = aws_iam_role.terraform_state_access.arn
    }]
  })
}

resource "aws_iam_group_policy_attachment" "assume_role" {
  group      = aws_iam_group.devops.name
  policy_arn = aws_iam_policy.assume_terraform_role.arn
}


resource "aws_iam_policy" "terraform_state_access" {
  name = "terraform-state-s3-access"

  policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ListStateBucket",
      "Effect": "Allow",
      "Action": [
        "s3:ListBucket"
      ],
      "Resource": "arn:aws:s3:::terraform-state-bucket-12593"
    },
    {
      "Sid": "ManageTerraformState",
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:PutObject"
      ],
      "Resource": "arn:aws:s3:::terraform-state-bucket-12593/dev/*.tfstate"
    },
    {
      "Sid": "ManageTerraformLock",
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject"
      ],
      "Resource": "arn:aws:s3:::terraform-state-bucket-12593/dev/*.tfstate.tflock"
    }
  ]
})
}

resource "aws_iam_role_policy_attachment" "state_access" {
  role       = aws_iam_role.terraform_state_access.name
  policy_arn = aws_iam_policy.terraform_state_access.arn
}