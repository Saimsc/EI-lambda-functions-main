#Common
region = "eu-west-1"
tags = {
  Application      = "Integration Services AS"
  SupportTeam      = "eisupport@easyjet.com"
  CostOwnerTeam    = "EICC"
  EnvironmentType  = "Test"
  CostCentre       = "88550"
  GDPR_Compliance  = "N"
  PCI_Compliance   = "N"
  NIS-D_Compliance = "N"
}
#IAM role
iam_roles = {
  auto_patching = {
    role_name    = "ei-auto-patching-role"
    policies = ["auto_patching.json", "cloudwatch.json"]
  }

  s3_lambda = {
    role_name    = "ei-s3lambda-role"
    policies = ["s3_rw.json", "cloudwatch.json"]
  }
}


lambda_details = {
  "auto_patching" = {
    function_name                 = "ei-ec2-patching"
    function_description          = "Lambda To Tag Patching"
    function_filename             = "Auto-Patching_Tags.zip"
    function_handler              = "Auto-Patching_Tags.lambda_handler"
    package_type                  = "Zip"
    runtime_lambda                = "python3.13"
    lambda_timeout                = 120
    memory_size                   = 512
    function_package_type         = "zip"
    function_source_path          = "../lambda_function/Auto-Patching_Tags.py"
    function_output_path_filename = "Auto-Patching_Tags.zip"
    environment_variables = {
      pam_instance_ids_1a = "i-058cd43c19858a26d"
      pam_instance_ids_1b = "i-06644ded3d9140f11"
      dom_instance_ids_1a = "i-0fb2f2554235b8191"
      dom_instance_ids_1b = "i-02dce371c4a567103"
    }
  }

  "s3_lambda" = {
    function_name                 = "ei-s3lambda"
    function_description          = "Lambda To Process S3 Events"
    function_filename             = "hello.zip"
    function_handler              = "hello.lambda_handler"
    package_type                  = "Zip"
    runtime_lambda                = "python3.13"
    lambda_timeout                = 120
    memory_size                   = 512
    function_package_type         = "zip"
    function_source_path          = "../lambda_function/hello.py"
    function_output_path_filename = "hello.zip"

  }
}