resource "aws_subnet" "public_subnet" {
    vpc_id = var.vpc_id
    cidr_block = var.subnet_cidr_block
    availability_zone = var.availability_zone
    tags = {
        Name = "${var.env_prefix}-subnet-1"
    }
}
resource "aws_internet_gateway" "my_app_igw" {
    vpc_id = var.vpc_id
    tags = {
        Name = "${var.env_prefix}-igw"
    }

}

resource "aws_default_route_table" "my_app_route_table" {
    default_route_table_id = var.default_route_table_id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_app_igw.id
    }
    tags = {
        Name = "${var.env_prefix}-route-table"
    }
  
}
resource "aws_route_table_association" "routetable_subnet" {
    subnet_id      = aws_subnet.public_subnet.id
    route_table_id = aws_default_route_table.my_app_route_table.id
}