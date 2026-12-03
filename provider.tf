provider "aws" {
  region = var.region-name
}

terraform {
  backend "s3" {
    bucket       = "ritesh-lock-demo-bucket"
    key          = "terraform.tfstate01"
    region       = "us-west-2"
    use_lockfile = true
  }
}

