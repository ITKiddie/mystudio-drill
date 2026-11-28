terraform {
  required_version = ">= 1.11.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket       = "drill-tf-state-unique-itkiddie"
    key          = "drill/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # bloqueo nativo en S3, ya no hace falta DynamoDB
  }
}

provider "aws" {
  region = "us-east-1"
}
