# Secrets Manager secret for lambda function credentials
resource "aws_secretsmanager_secret" "lambda_credentials" {
  name = "my-terraform-lambda-credentials"
  description = "Credentials for Terraform Lambda function"

  tags = local.common_tags
}

resource "aws_secretsmanager_secret_version" "lambda_credentials" {
  secret_id     = aws_secretsmanager_secret.lambda_credentials.id
  secret_string = jsonencode({
    username = "my-user"
    password = "p@55w0rd"
  })
}

# SSM Parameter to store the Secrets Manager ARN
resource "aws_ssm_parameter" "lambda_secret_arn" {
  name  = "/lambda/${var.environment}/my-terraform-lambda/credentials_secret_arn"
  type  = "SecureString"
  value = aws_secretsmanager_secret.lambda_credentials.arn

  tags = local.common_tags
}
