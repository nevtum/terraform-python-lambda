data "archive_file" "package" {
  type        = "zip"
  source_dir  = "../.build/my_terraform_lambda"
  output_path = "../.build/handler.zip"
}

resource "aws_lambda_function" "handler" {
  filename         = data.archive_file.package.output_path
  function_name    = "MyTerraformLambda"
  description      = "Example lambda deployed using Terraform"
  role             = aws_iam_role.lambda-role.arn
  handler          = "my_terraform_lambda.handler.lambda_handler"
  source_code_hash = data.archive_file.package.output_base64sha256
  runtime          = "python3.13"
  timeout          = 30

  environment {
    variables = {
      ENV        = "Staging"
      SECRET_ARN = aws_ssm_parameter.lambda_secret_arn.value
    }
  }

  tags = local.common_tags
}
