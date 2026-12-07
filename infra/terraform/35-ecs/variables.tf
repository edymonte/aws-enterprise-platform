variable "image_tag" {
  description = "Existing immutable BIA image tag in the registry."
  type        = string
  default     = "v1.0.0"

  validation {
    condition     = var.image_tag != "latest" && can(regex("^[A-Za-z0-9_][A-Za-z0-9_.-]{0,127}$", var.image_tag))
    error_message = "Use a valid immutable image tag, not latest."
  }
}

variable "app_port" {
  type    = number
  default = 8080
}

variable "certificate_arn" {
  description = "Optional regional ACM certificate for the ECS ALB."
  type        = string
  default     = ""
}

variable "desired_count" {
  type    = number
  default = 2

  validation {
    condition     = var.desired_count >= var.min_capacity && var.desired_count <= var.max_capacity
    error_message = "Desired count must be within the autoscaling bounds."
  }
}

variable "min_capacity" {
  type    = number
  default = 2

  validation {
    condition     = var.min_capacity >= 2
    error_message = "At least two tasks are required for the HA lab."
  }
}

variable "max_capacity" {
  type    = number
  default = 6

  validation {
    condition     = var.max_capacity >= var.min_capacity
    error_message = "Maximum capacity must be at least the minimum."
  }
}

variable "cpu" {
  type    = number
  default = 256
}

variable "memory" {
  type    = number
  default = 512
}
