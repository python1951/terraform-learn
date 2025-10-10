variable vpc_cidr_block{
    description = "value of cidr block"
    
}
variable "my_ip" {
  description = "Your IP address in CIDR notation"
  type        = string
}
variable subnet_cidr_block{
    description = "value of subnet cidr block"
    type=string
}
variable availability_zone{
    description = "value of availability zone"
    type=string
    default="ap-south-1a"
}
variable "public-key" {
  
}
variable "private_key" {
  
}
variable env_prefix {
  description = "Environment prefix for resource names"
  type        = string
  default     = "dev"
  
}
variable "instance_type" {
  
}