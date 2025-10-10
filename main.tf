terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.14.1"
    }
  }
}

provider "aws" {
  region = "ap-south-1"

}

resource "aws_vpc" "dev-vpc" {
    cidr_block = var.vpc_cidr_block
    tags = {
        Name = "${var.env_prefix}-vpc"
    }
}

module "myapp-subnet" {
  source="./module/subnet"
  subnet_cidr_block=var.subnet_cidr_block
  availability_zone=var.availability_zone
  env_prefix=var.env_prefix
  vpc_id=aws_vpc.dev-vpc.id
  default_route_table_id=aws_vpc.dev-vpc.default_route_table_id

  
}



module "myapp-webserver" {
  source="./module/webserver"
  env_prefix=var.env_prefix
  public-key=var.public-key
  private-key=var.private_key
  instance_type=var.instance_type
  availability_zone=var.availability_zone
  vpc_id=aws_vpc.dev-vpc.id
  subnet_id=module.myapp-subnet.subnet.id
  
}