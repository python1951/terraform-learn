terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.14.1"
    }
  }
}
variable "access_key" {
  
}
variable "secret_key" {
  
}
provider "aws" {
  region = "ap-south-1"
  access_key= var.access_key
  secret_key= var.secret_key
}
variable cidr_blocks{
    description = "value of cidr block"
    type=list(object({
        cidr_block = string
        name = string
    }))
    
}
resource "aws_vpc" "dev-vpc" {
    cidr_block = var.cidr_blocks[0].cidr_block
    tags = {
        Name = var.cidr_blocks[0].name
    }
}


resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.dev-vpc.id
    cidr_block = var.cidr_blocks[1].cidr_block
    availability_zone = "ap-south-1a"
}
data "aws_vpc" "existing_vpc" {
  default = true
}

resource "aws_subnet" "private_subnet" {
    vpc_id = data.aws_vpc.existing_vpc.id
    cidr_block = "172.31.48.0/20"
    availability_zone = "ap-south-1a"
}

output "dev_vpc_id" {
    value = aws_vpc.dev-vpc.id
}

output "dev_public_subnet_id" {
    value = aws_subnet.public_subnet.id
}