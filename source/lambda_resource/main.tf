module "iam_role" {
  source = "../modules/iam_role"

  roles = var.iam_roles
  tags  = var.tags
}

module "lambda" {
  providers = {
    aws = aws.aws
  }
  source   = "../modules/EI_aws_lambda"
  for_each = var.lambda_details

  function_name                 = each.value["function_name"]
  function_description          = each.value["function_description"]
  package_type                  = each.value["package_type"]
  image_uri                     = try(each.value["image_uri"], null)
  function_filename             = try(each.value["function_filename"], null)
  function_handler              = try(each.value["function_handler"], null)
  runtime_lambda                = try(each.value["runtime_lambda"], null)
  lambda_timeout                = try(each.value["lambda_timeout"], null)
  memory_size                   = try(each.value["memory_size"], null)
  function_package_type         = try(each.value["function_package_type"], null)
  function_source_path          = try(each.value["function_source_path"], null)
  function_output_path_filename = try(each.value["function_output_path_filename"], null)
  role_arn = module.iam_role.role_arns[each.key]
  tags                  = var.tags
  environment_variables = try(each.value["environment_variables"], {})
}
