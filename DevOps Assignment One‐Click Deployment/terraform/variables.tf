variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-west-1"
}

variable "vpc_cidr" {
  description = "CIDR for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDRs for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDRs for private subnets"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "Port app listens on"
  type        = number
  default     = 8080
}

variable "asg_min_size" {
  type        = number
  default     = 1
}

variable "asg_desired_capacity" {
  type        = number
  default     = 2
}

variable "asg_max_size" {
  type        = number
  default     = 3
}

variable "acm_certificate_arn" {
  description = "ACM cert ARN for HTTPS listener (leave empty to skip HTTPS)"
  type        = string
  default     = ""
}

variable "route53_zone_id" {
  description = "Route53 hosted zone ID (optional)"
  type        = string
  default     = ""
}

variable "route53_record_name" {
  description = "Record name for the ALB (optional, e.g. api.example.com)"
  type        = string
  default     = ""
}