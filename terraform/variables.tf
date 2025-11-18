variable "project_name" {
  type        = string
  description = "Project name prefix for tagging"
  default     = "aws-infra-automation"
}

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  type = list(object({
    cidr_block = string
    az         = string
  }))

  default = [
    {
      cidr_block = "10.0.1.0/24"
      az         = "ap-south-1a"
    },
    {
      cidr_block = "10.0.2.0/24"
      az         = "ap-south-1b"
    }
  ]
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "EC2 key pair name"
  default     = "aws-infra-key"
}

variable "asg_min_size" {
  type    = number
  default = 1
}

variable "asg_max_size" {
  type    = number
  default = 3
}

variable "asg_desired_capacity" {
  type    = number
  default = 1
}
