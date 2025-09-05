terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
    local = {
      source = "hashicorp/local"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "python_app_instance" {
  ami           = "ami-02c21308fed24a8ab"
  instance_type = var.instance_type
  key_name = "arif-862593774751-ec2-key"
  vpc_security_group_ids = [ aws_security_group.ssh-access.id ]
  subnet_id = var.subnet_id
  user_data = file("userdata/script.sh")
  root_block_device {
    volume_size = 40
    volume_type = "gp3"
    delete_on_termination = "true"
  }

  tags = {
    Name = "DeployWebServerAppEC2"
  }
}


resource "aws_security_group" "ssh-access" {
  name = "ssh-access"
  description = "AllowSSH access from the Internet"
  ingress {
  from_port = 22
  to_port = 22
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  }
}


resource "aws_s3_bucket" "finance" {
    bucket = var.bucket_name
    tags = {
      Description = "Finance and Payroll"
    }
}
resource "aws_iam_user" "admin-user" {
  name = var.iam_user_name
  tags = {
    Description = "Team Leader"
  }
}

resource "local_file" "pet" {
  filename = "/Users/arif/Documents/GitHub/V2-DevOps/v2-terraform-iaac/cluster1-aws-ec2/pets.txt"
  content = "We love don't pets!"
}
