terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "> 6.0.0"
    }
  }

  backend "s3" {
    bucket       = "roboshop-dev-remote-state09"
    region       = "us-east-1"
    encrypt      = true
    key          = "workspace_state.tfstate"
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}

