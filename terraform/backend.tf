terraform {

  backend "s3" {

    bucket = "bhuvan-terraform-state-bucket"

    key = "gha-ecs/terraform.tfstate"

    region = "ap-southeast-2"

    dynamodb_table = "terraform-locks"

    encrypt = true
  }
}