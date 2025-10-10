variable subnet_cidr_block{
    description = "value of subnet cidr block"
    type=string
}
variable availability_zone{
    description = "value of availability zone"
    type=string
    default="ap-south-1a"
}
variable env_prefix {
  description = "Environment prefix for resource names"
  type        = string
  default     = "dev"
  
}
variable "vpc_id" {
  
}
variable "default_route_table_id" {
  
}