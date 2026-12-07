terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Backend S3 para estado remoto (compartilhado entre CI/CD e time)
  # Os valores são injetados via -backend-config no terraform init:
  #   bucket = <TF_STATE_BUCKET secret>
  #   key    = bia/<environment>/terraform.tfstate
  #   region = us-east-1
  backend "s3" {
    encrypt      = true
    use_lockfile = true # locking nativo S3 (Terraform >= 1.10) — sem DynamoDB necessário
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project    = "BIA"
      ManagedBy  = "Terraform"
      Repository = "github.com/seu-usuario/seu-repo"
    }
  }
}
