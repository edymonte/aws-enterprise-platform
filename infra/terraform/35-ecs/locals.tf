locals {
  prefix = "${var.org}-bia-${var.environment}-${var.name_suffix}"
  image  = "${data.terraform_remote_state.registry.outputs.repository_url}:${var.image_tag}"
}
