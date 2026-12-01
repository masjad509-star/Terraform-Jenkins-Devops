terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "my_vm" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"   # use t2.micro if that's what your free tier covers

  tags = {
    Name = "Jenkins-Terraform-VM"
  }
}

output "instance_id" {
  value = aws_instance.my_vm.id
}
