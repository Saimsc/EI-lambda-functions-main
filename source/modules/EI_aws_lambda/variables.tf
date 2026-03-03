variable "function_name" {
  description = "Function name for the secrets update Lambda"
  type        = string
}

variable "function_description" {
  description = "Description for the secrets update Lambda"
  type        = string
}

variable "function_filename" {
  description = "Filename for the secrets update Lambda"
  type        = string
}

variable "function_handler" {
  description = "Handler for the secrets update Lambda"
  type        = string
}
variable "role_arn" {
  description = "ARN of an AWS IAM Role"
  type        = string
  default     = null
}
variable "runtime_lambda" {
  description = "Runtime for the Lambda function"
  type        = string
}

variable "lambda_timeout" {
  description = "Timeout for the Lambda function in seconds"
  type        = number
  default     = null
}
variable "memory_size" {
  description = "The memory size for the Lambda function"
  type        = number
  default     = null
}
variable "function_package_type" {
  type        = string
  description = "function package type for lambda"
}
variable "function_source_path" {
  type        = string
  description = "function source path"
}
variable "function_output_path_filename" {
  type        = string
  description = "function filename for lambda"
}
variable "environment_variables" {
  description = "Environment variables for the Lambda function"
  type        = map(string)
  default     = {}
}
variable "package_type" {
  description = "The package type for the Lambda function (Zip or Image)"
  type        = string
  default     = null
}
variable "image_uri" {
  description = "The URI of the Docker image in ECR (required if package_type is Image)"
  type        = string
  default     = null
}
variable "tags" {
  description = "Tags details"
  type        = map(string)
}