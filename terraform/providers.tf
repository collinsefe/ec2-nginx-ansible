terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Terraform   = "true"
      Name        = "${var.name}-web-server"
      Project     = "team-alpha"
      Environment = var.environment
      ManagedBy   = "Terraform"
      Shutdown    = "22:00" # Auto-shutdown at 10pm (UTC) to save money
    }
  }
}
