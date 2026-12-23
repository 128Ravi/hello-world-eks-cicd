
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "Development"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "hello-world"
}
