terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.8.0"
    }
  }
   backend "s3" {
    bucket = "81pa-remote-state"
    key    = "workspace-demo"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
  }

}

provider "aws" {
  # Configuration options
  region  = "us-east-1"
}