terraform {
  backend "s3" {
    bucket  = "devopsproject-terraform-state"
    key     = "devopsproject/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
