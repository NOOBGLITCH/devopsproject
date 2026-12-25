terraform {
  backend "s3" {
    bucket  = "noobglitch-devopsproject-tfstate"
    key     = "devopsproject/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}
