provider "aws" {
  region = var.aws_region
}

resource "aws_iam_group" "iam_group" {
  name = var.iam_group

}

resource "aws_iam_policy" "iam_policy" {
  name = var.policy_name

  policy = templatefile("${path.module}/policy.json", {
    bucket_name = var.bucket_name
    permissions = jsonencode(var.permissions)
  })

  tags = {
    Project = var.tag_name
  }
}

resource "aws_iam_role" "iam_role" {
  name = var.iam_role
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Project = var.tag_name
  }
}

resource "aws_iam_role_policy_attachment" "attachment" {
  role       = aws_iam_role.iam_role.name
  policy_arn = aws_iam_policy.iam_policy.arn
}

resource "aws_iam_instance_profile" "instance_profile" {
  name = var.iam_instance_profile
  role = aws_iam_role.iam_role.name

  tags = {
    project = var.tag_name
  }
}