terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
    tls = {
        source = "hashicorp/tls"
        version = "~> 4.0"
    }
  }
}

provider "aws" {
    region = var.aws_region
  
}
resource "aws_instance" "web" {
    ami = "ami-073130f74f5ffb161"
    instance_type = var.instance_type
    key_name = aws_key_pair.ec2_keypair.key_name
    vpc_security_group_ids = [aws_security_group.ec2_sg.id] 
}