provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "sg" {
  name = "allow_ssh"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "myec2" {
  ami           = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"

  key_name = "my-key"

  vpc_security_group_ids = [aws_security_group.sg.id]

  tags = {
    Name = "VSCode-EC2"
  }
}