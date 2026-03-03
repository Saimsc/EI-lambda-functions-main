variable "region" {
  description = "AWS region"
  type        = string
}
variable "lambda_details" {
  description = "Lambda details"
  type        = any
}
variable "tags" {
  description = "Tags details"
  type        = map(string)
}

variable "iam_roles" {
  description = "IAM roles for Lambdas (with multiple policies)"
  type = map(object({
    role_name = string
    policies  = list(string)
  }))
}



variable "environment_variables" {
    type        = map(string)
    description = "Environment variables for the Lambda function"
    default     = null
}
