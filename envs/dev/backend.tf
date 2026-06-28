terraform {
  backend "s3" {
    bucket         = "myapp-terraform-state-123456789"
    key            = "dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "myapp-terraform-locks"
    encrypt        = true
  }
}