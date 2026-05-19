variable "aws_region" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "iam_group" {
  type = string
}

variable "policy_name" {
  type = string
}

variable "permissions" {
  type = list(string)
}

variable "iam_role" {
  type = string
}

variable "iam_instance_profile" {
  type = string
}

variable "tag_name" {
  type = string
}