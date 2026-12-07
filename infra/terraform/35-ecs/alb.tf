# -------------------------------------------------------
# Security Group — ALB (restricted to lab operator CIDRs)
# -------------------------------------------------------
resource "aws_security_group" "alb" {
  name        = "${local.prefix}-sg-alb"
  description = "Permite HTTP/HTTPS de entrada para o ALB"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id

  ingress {
    description = "HTTP from operator CIDRs"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = data.terraform_remote_state.network.outputs.operator_ip_ranges
  }

  ingress {
    description = "HTTPS from operator CIDRs"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = data.terraform_remote_state.network.outputs.operator_ip_ranges
  }

  egress {
    description = "Saída apenas para a porta da aplicação (subnets privadas)"
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = data.terraform_remote_state.network.outputs.private_subnet_cidrs
  }

  tags = { Name = "${local.prefix}-sg-alb" }
}

# -------------------------------------------------------
# Security Group — App (aceita tráfego APENAS do ALB)
# -------------------------------------------------------
resource "aws_security_group" "app" {
  name        = "${local.prefix}-sg-app"
  description = "Permite tráfego de entrada somente do Security Group do ALB"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id

  ingress {
    description     = "Porta da app — exclusivamente do ALB"
    from_port       = var.app_port
    to_port         = var.app_port
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "Saída para internet via NAT (pull de imagem, logs, etc.)"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${local.prefix}-sg-app" }
}

# -------------------------------------------------------
# Application Load Balancer
# -------------------------------------------------------
resource "aws_lb" "main" {
  name               = "${local.prefix}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets            = data.terraform_remote_state.network.outputs.public_subnet_ids

  enable_deletion_protection = false

  tags = { Name = "${local.prefix}-alb" }
}

# -------------------------------------------------------
# Target Group — health check via /healthz
# -------------------------------------------------------
resource "aws_lb_target_group" "app" {
  name        = "${local.prefix}-tg"
  port        = var.app_port
  protocol    = "HTTP"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id
  target_type = "ip"

  health_check {
    enabled             = true
    path                = "/healthz"
    port                = "traffic-port"
    protocol            = "HTTP"
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
    matcher             = "200"
  }

  tags = { Name = "${local.prefix}-tg" }
}

# -------------------------------------------------------
# Listener HTTP
# • Sem certificado: encaminha ao target group
# • Com certificado: redireciona para HTTPS (301)
# -------------------------------------------------------
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = var.certificate_arn != "" ? "redirect" : "forward"

    dynamic "redirect" {
      for_each = var.certificate_arn != "" ? [1] : []
      content {
        port        = "443"
        protocol    = "HTTPS"
        status_code = "HTTP_301"
      }
    }

    dynamic "forward" {
      for_each = var.certificate_arn == "" ? [1] : []
      content {
        target_group {
          arn = aws_lb_target_group.app.arn
        }
      }
    }
  }
}

# -------------------------------------------------------
# Listener HTTPS (opcional — ativado quando certificate_arn != "")
# Usa a política TLS 1.2+ recomendada pela AWS
# -------------------------------------------------------
resource "aws_lb_listener" "https" {
  count = var.certificate_arn != "" ? 1 : 0

  load_balancer_arn = aws_lb.main.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = var.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}
