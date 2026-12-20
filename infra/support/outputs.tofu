output "registry" {
  description = "Registry address. Contains the account number, so store it as a GitHub secret."
  value       = "${var.account_id}.dkr.ecr.${local.region}.amazonaws.com"
  sensitive   = true
}

output "ci_publisher_role_arn" {
  description = "Role for CI to assume. Contains the account number, so store it as a GitHub secret."
  value       = aws_iam_role.ci_publisher.arn
  sensitive   = true
}
