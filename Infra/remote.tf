terraform {
  backend "s3" {
    bucket = "incident-app-statefile"
    key    = "statefile/terraform.tfstate"
    region = "ap-south-1"
  }
}