variable "aws_region" {
  description = "aws region"
  type        = string
}

variable "bucket_name" {
  description = "name of bucket"
  type        = string
}

variable "iam_group" {
  description = "iam group name"
  type        = string
}

variable "policy_name" {
  description = "name of the policy"
  type        = string
}

variable "permissions" {
  description = "permissions specified"
  type        = list(string)
}

variable "iam_role" {
  description = "role name"
  type        = string
}

variable "iam_instance_profile" {
  description = "instance profile of iam"
  type        = string
}

variable "tag_name" {
  description = "name of the tag"
  type        = string
}