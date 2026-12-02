resource "aws_iam_policy" "assume_terraform_role" {
  name = "user-group-terraform-state-access"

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


data "aws_iam_policy_document" "user_ssm_access" {
  statement {
    sid    = "SSMDescribeAccess"
    effect = "Allow"

    actions = [
      "ssm:DescribeInstanceInformation",
      "ssm:DescribeSessions",
      "ssm:GetConnectionStatus",
      "ssm:DescribeInstanceProperties"
    ]

    resources = ["*"]
  }

  statement {
    sid    = "StartSessionOnInstances"
    effect = "Allow"

    actions = [
      "ssm:StartSession"
    ]

    resources = [
      "arn:aws:ec2:*:*:instance/*"
    ]

    condition {
      test     = "StringEquals"
      variable = "ssm:resourceTag/Environment"
      values   = ["dev"]
    }
  }

  statement {
    sid    = "AllowSessionDocument"
    effect = "Allow"

    actions = [
      "ssm:StartSession"
    ]

    resources = [
      "arn:aws:ssm:*:*:document/SSM-SessionManagerRunShell"
    ]
  }

  statement {
    sid    = "ManageOwnSessions"
    effect = "Allow"

    actions = [
      "ssm:ResumeSession",
      "ssm:TerminateSession"
    ]

    resources = [
      "arn:aws:ssm:*:*:session/&{aws:userid}-*"
    ]
  }
}

resource "aws_iam_policy" "user_ssm_access" {
  name        = "user-group-ssm-access"
  description = "Allow users to connect to EC2 instances using SSM"

  policy = data.aws_iam_policy_document.user_ssm_access.json
}

resource "aws_iam_group_policy_attachment" "group_ssm_policy_attachment" {
  group      = aws_iam_group.devops.name
  policy_arn = aws_iam_policy.user_ssm_access.arn
}
