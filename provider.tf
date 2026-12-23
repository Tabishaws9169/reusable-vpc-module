terraform {
  backend "s3" {
    bucket       = "amzn-modules-practice-eric"
    key          = "terraform.tfstate"
    encrypt      = true
    use_lockfile = true
    region       = "us-east-1"
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"


    }
  }
}
provider "aws" {
  region = "us-east-1"

}