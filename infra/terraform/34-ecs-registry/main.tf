resource "aws_ecr_repository" "bia" {
  name                 = "${var.org}-bia-${var.environment}-${var.name_suffix}"
  image_tag_mutability = "IMMUTABLE"
  force_delete         = false

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }
}
