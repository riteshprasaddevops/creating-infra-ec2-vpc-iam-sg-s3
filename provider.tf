provider "aws" {
  region = var.region-name
}

terraform {
  backend "s3" {
    bucket       = "ritesh-lock-demo-bucket"
    key          = "terraform.tfstate01"
    region       = "us-west-2" # Must match your bucket's actual region
    use_lockfile = true        # Enables native S3 state locking (TF 1.10+)
  }
}

