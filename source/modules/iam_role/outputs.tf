output "role_arns" {
  description = "Map of role ARNs by key"
  value = {
    for k, r in aws_iam_role.lambda_role : k => r.arn
  }
}
