locals {
  # Prefixo único para todos os recursos — evita colisão entre ambientes
  prefix = "${var.app_name}-${var.environment}"

  # Tags comuns herdadas por todos os recursos via default_tags no provider
  # (definidas em main.tf — aqui ficam apenas valores computados extras)
  az_count = length(var.availability_zones)
}
