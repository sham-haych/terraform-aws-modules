resource "aws_lambda_function" "this" {
  function_name = var.function_name
  runtime       = var.runtime
  handler       = var.handler
  role          = var.role_arn
  filename      = var.filename

  environment {
    variables = var.environment_variables
  }

  tags = {
    Name = var.function_name
  }
}
