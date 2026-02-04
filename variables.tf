variable "aws_region" {
  description = "AWS region"
  type = string
  default = "eu-north-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type = string
  default = "t3.micro"
}

variable "key_name" {
  description = "Name of the EC2 Key Pair"
  type = string
  default = "my-terraform-key"
}