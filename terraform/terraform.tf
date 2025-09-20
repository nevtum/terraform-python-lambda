terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 3.55.0"
    }
  }

  backend "s3" {
    bucket = "x-build-artifacts"
    key    = "terraform/python_terraform_lambda.tfstate"
    region = "ap-southeast-2"
  }
}

# Common tags to be used across resources
variable "environment" {
  description = "Environment for the resources"
  type        = string
  default     = "Staging"
}

locals {
  common_tags = {
    Environment = var.environment
    Project     = "MyTerraformLambda"
    ManagedBy   = "Terraform"
  }
}

provider "aws" {
  region = "ap-southeast-2"
}
