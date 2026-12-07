# Upstream layer outputs (layered state: each layer owns its S3 object).

data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "10-network.tfstate"
    region = var.state_region
  }
}

variable "state_bucket" {
  description = "Output of 00-bootstrap (written to .runtime/common.tfvars.json)."
  type        = string
}

variable "state_region" {
  type    = string
  default = "us-east-1"
}

data "terraform_remote_state" "registry" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "34-ecs-registry.tfstate"
    region = var.state_region
  }
}
