terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "./modules/vpc"

  cidr = "10.0.0.0/16"
  name = "my-vpc"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnets = [
    "10.0.101.0/24",
    "10.0.102.0/24"
  ]
}

module "s3" {
  source = "./modules/s3"

  bucket_name = "sham-terraform-s3-12345"
  versioning  = true
}

resource "aws_iam_role" "lambda_role" {
  name = "lambda-basic-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}
module "lambda" {
  source = "./modules/lambda"

  function_name = "terraform-demo-lambda"
  runtime       = "python3.9"
  handler       = "index.handler"
  role_arn      = aws_iam_role.lambda_role.arn
  filename      = "lambda.zip"

  environment_variables = {
    ENV = "dev"
  }
}
module "ec2" {
  source = "./modules/ec2"

  ami_id        = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  subnet_id = module.vpc.public_subnet_ids[0]
  vpc_id    = module.vpc.vpc_id
}
module "ecr" {
  source = "./modules/ecr"

  repository_name = "terraform-demo-ecr"
  scan_on_push    = true
}
