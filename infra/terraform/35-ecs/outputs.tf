output "alb_dns_name" {
  description = "DNS do Application Load Balancer — use para acessar a aplicação"
  value       = aws_lb.main.dns_name
}

output "alb_arn" {
  description = "ARN do ALB"
  value       = aws_lb.main.arn
}

output "api_versao_url" {
  description = "URL da rota de backend /api/versao"
  value       = "http://${aws_lb.main.dns_name}/api/versao"
}

output "ecs_cluster_name" {
  description = "Nome do cluster ECS"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  description = "Nome do serviço ECS"
  value       = aws_ecs_service.app.name
}

output "vpc_id" {
  description = "ID da VPC compartilhada"
  value       = data.terraform_remote_state.network.outputs.vpc_id
}

output "public_subnet_ids" {
  description = "IDs das subnets públicas (ALB)"
  value       = data.terraform_remote_state.network.outputs.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs das subnets privadas (aplicação)"
  value       = data.terraform_remote_state.network.outputs.private_subnet_ids
}
