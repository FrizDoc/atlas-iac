variable "aws_region" {
  type        = string
  description = "AWS region."
  default     = "ap-south-2"
}
variable "project_name" {
  type        = string
  default     = "ecs-production-platform"
}
variable "environment" {
  type        = string
  default     = "dev"
}
variable "vpc_cidr" {
  type    = string
  default = "10.30.0.0/16"
}
variable "availability_zones" {
  type    = list(string)
  default = ["ap-south-2a", "ap-south-2b"]
  validation {
    condition     = length(var.availability_zones) == 2
    error_message = "Provide exactly two AZs."
  }
}
variable "frontend_image" {
  type        = string
  description = "Full ECR image URI including tag; replace before applying ECS service."
  default     = "public.ecr.aws/docker/library/nginx:stable"
}
variable "api_image" {
  type        = string
  description = "Full ECR image URI including tag; replace with your API image."
  default     = "public.ecr.aws/docker/library/nginx:stable"
}
variable "worker_image" {
  type        = string
  description = "Full ECR image URI including tag; replace with your worker image."
  default     = "public.ecr.aws/docker/library/busybox:stable"
}
