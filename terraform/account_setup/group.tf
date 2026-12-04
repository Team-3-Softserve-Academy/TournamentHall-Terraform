resource "aws_iam_group" "devops" {
  name = var.group_name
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