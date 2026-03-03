resource "aws_lambda_function" "lambda_function" {
  function_name = var.function_name
  description   = var.function_description
  package_type  = var.package_type
  timeout       = var.lambda_timeout
  memory_size   = var.memory_size
  role          = var.role_arn

  # Use Zip or Image depending on package_type
  filename  = var.package_type == "Zip"   ? data.archive_file.lambda[0].output_path : null
  handler   = var.package_type == "Zip"   ? var.function_handler : null
  runtime   = var.package_type == "Zip"   ? var.runtime_lambda   : null
  image_uri = var.package_type == "Image" ? var.image_uri        : null

  environment {
    variables = var.environment_variables
  }

  tags = var.tags
}

# Archive Lambda source if package type is Zip
data "archive_file" "lambda" {
  count       = var.package_type == "Zip" ? 1 : 0
  type        = var.function_package_type
  source_file = var.function_source_path
  output_path = var.function_output_path_filename
}
