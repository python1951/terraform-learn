resource "aws_security_group" "my_app_sg" {
    vpc_id = var.vpc_id
    tags = {
        Name = "${var.env_prefix}-sg"
    }
    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
}
  egress {
       from_port = 0
        to_port   = 0
        protocol  = "-1"
        cidr_blocks = ["0.0.0.0/0"]
  
  }
}

data "aws_ami" "my-app-ami"{

  most_recent = true
  owners = [ "amazon" ]
  filter {
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
  filter {
    name = "virtualization-type"
    values = ["hvm"]
  }
}


resource "aws_key_pair" "ssh-key" {
  key_name   = "server-key"
  public_key = var.public-key
}


resource "aws_instance" "my-app-server" {

  ami = data.aws_ami.my-app-ami.id
  instance_type = var.instance_type
  tags = {
    Name = "${var.env_prefix}-ec2-instance"
  }
  subnet_id = var.subnet_id
  vpc_security_group_ids = [aws_security_group.my_app_sg.id]
  availability_zone = var.availability_zone
  # user_data = file("user_data.sh")
  connection {
    type= "ssh"
    host = self.public_ip
    user = "ec2-user"
    private_key = file(var.private-key)
  }
  provisioner "file" {
    source      = "user_data.sh"
    destination = "/home/ec2-user/user_data.sh"
    
  }
    provisioner "remote-exec" {
    inline = [
      "chmod +x /home/ec2-user/user_data.sh",
      "sudo /home/ec2-user/user_data.sh"
    ]
  }
  provisioner "local-exec" {
    command = "echo ${self.public_ip} >> ip_address.txt"
    
  }
  associate_public_ip_address = true
  key_name = aws_key_pair.ssh-key.key_name


  }  