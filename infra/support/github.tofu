locals {
  github_oidc_host = "token.actions.githubusercontent.com"

  # GitHub's immutable subject format: names plus permanent owner and repository IDs.
  github_subject = "repo:facet-acq@30386676/facet@1504641375:ref:refs/heads/main"
}

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://${local.github_oidc_host}"
  client_id_list = ["sts.amazonaws.com"]
}

resource "aws_iam_role" "ci_publisher" {
  name                 = "facet-ci-publisher"
  description          = "Publishes FACET component images from CI on main"
  max_session_duration = 3600

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRoleWithWebIdentity"
      Principal = { Federated = aws_iam_openid_connect_provider.github.arn }
      Condition = {
        StringEquals = {
          "${local.github_oidc_host}:aud" = "sts.amazonaws.com"
          "${local.github_oidc_host}:sub" = local.github_subject
        }
      }
    }]
  })
}

resource "aws_iam_role_policy" "ci_publisher" {
  name = "publish-images"
  role = aws_iam_role.ci_publisher.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        # This action does not support resource-level permissions.
        Effect   = "Allow"
        Action   = "ecr:GetAuthorizationToken"
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:BatchGetImage",
          "ecr:CompleteLayerUpload",
          "ecr:DescribeImages",
          "ecr:GetDownloadUrlForLayer",
          "ecr:InitiateLayerUpload",
          "ecr:PutImage",
          "ecr:UploadLayerPart",
        ]
        Resource = "arn:aws:ecr:${local.region}:${var.account_id}:repository/facet/*"
      },
    ]
  })
}
