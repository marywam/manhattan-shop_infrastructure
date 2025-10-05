variable "region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "profile" {
  description = "AWS CLI profile name"
  default     = "default"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2 key pair name"
}

variable "dockerhub_username" {
  description = "DockerHub username"
}

variable "dockerhub_password" {
  description = "DockerHub password"
  sensitive   = true
}
