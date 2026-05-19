output "iam_group_name" {
  value = aws_iam_group.iam_group.name
}

output "iam_policy_arn" {
  value = aws_iam_policy.iam_policy.arn
}

output "iam_role_name" {
  value = aws_iam_role.iam_role.name
}

output "iam_instance_profile_name" {
  value = aws_iam_instance_profile.instance_profile.name
}