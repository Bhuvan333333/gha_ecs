resource "aws_ecr_repository" "calculator" {
  name                 = var.app_name
  image_tag_mutability = "MUTABLE"
  force_delete         = true
}