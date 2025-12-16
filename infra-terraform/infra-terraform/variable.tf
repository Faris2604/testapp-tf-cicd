variable "aws_region" {
  default = "ap-south-1"
}

variable "project_name" {
  default = "testapp"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "frontend_image" {
  description = "ECR image URI for frontend"
}

variable "backend_image" {
  description = "ECR image URI for backend"
}

variable "db_username" {
  description = "DB username"
}

variable "db_password" {
  description = "DB password"
}
