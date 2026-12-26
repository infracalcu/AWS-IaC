terraform {

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">=6.75.0"
    }
  }

  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "aws" {
  region = "us-east-1"
  alias  = "us-east-1"
}
