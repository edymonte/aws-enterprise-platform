variable "aws_region" {
  description = "Região AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.aws_region))
    error_message = "Formato inválido. Exemplo: us-east-1, sa-east-1."
  }
}

variable "app_name" {
  description = "Nome da aplicação — usado como prefixo em todos os recursos"
  type        = string
  default     = "bia"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,20}$", var.app_name))
    error_message = "Deve conter apenas letras minúsculas, números e hífens (máx. 20 chars)."
  }
}

variable "environment" {
  description = "Ambiente de deploy"
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Valores aceitos: dev, staging, prod."
  }
}

variable "vpc_cidr" {
  description = "CIDR block da VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "Deve ser um CIDR IPv4 válido."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDRs das subnets públicas (ALB) — um por AZ"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDRs das subnets privadas (aplicação) — um por AZ"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "availability_zones" {
  description = "Zonas de disponibilidade (mínimo 2 para alta disponibilidade)"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]

  validation {
    condition     = length(var.availability_zones) >= 2
    error_message = "São necessárias ao menos 2 AZs para alta disponibilidade."
  }
}

variable "app_port" {
  description = "Porta exposta pelo container da aplicação"
  type        = number
  default     = 8080

  validation {
    condition     = var.app_port > 1024 && var.app_port < 65536
    error_message = "Porta deve estar entre 1025 e 65535."
  }
}

variable "app_image" {
  description = "URI completo da imagem Docker no ECR (ex: 123456.dkr.ecr.us-east-1.amazonaws.com/bia-app:latest)"
  type        = string
  default     = "public.ecr.aws/nginx/nginx:latest"
}

variable "certificate_arn" {
  description = "ARN do certificado ACM para habilitar HTTPS no ALB (opcional)"
  type        = string
  default     = ""
}

variable "desired_count" {
  description = "Número inicial de tasks ECS — 3 para distribuir 1 task por AZ + reserva"
  type        = number
  default     = 3

  validation {
    condition     = var.desired_count >= 1
    error_message = "desired_count deve ser ao menos 1."
  }
}

variable "min_capacity" {
  description = "Número mínimo de tasks ECS (Auto Scaling)"
  type        = number
  default     = 3
}

variable "max_capacity" {
  description = "Número máximo de tasks ECS (Auto Scaling)"
  type        = number
  default     = 9

  validation {
    condition     = var.max_capacity >= var.min_capacity
    error_message = "max_capacity deve ser maior ou igual a min_capacity."
  }
}

variable "cpu" {
  description = "Unidades de CPU Fargate: 256=0.25vCPU | 512=0.5vCPU | 1024=1vCPU | 2048=2vCPU | 4096=4vCPU"
  type        = number
  default     = 1024 # 1 vCPU conforme arquitetura definida

  validation {
    condition     = contains([256, 512, 1024, 2048, 4096], var.cpu)
    error_message = "Valores válidos para Fargate: 256, 512, 1024, 2048, 4096."
  }
}

variable "memory" {
  description = "Memória para a task ECS em MB (mínimo 2048 para 1 vCPU no Fargate)"
  type        = number
  default     = 2048 # mínimo válido para cpu=1024

  validation {
    condition     = var.memory >= 512
    error_message = "Memória mínima para Fargate é 512 MB."
  }
}
