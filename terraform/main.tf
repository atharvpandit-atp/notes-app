provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "notes_app" {
  ami           = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"

  key_name = "AWS_evn-Automator"

  subnet_id = "subnet-05f3dd72f0bb8b4f5" 

  vpc_security_group_ids = [aws_security_group.notes_sg.id]

  tags = {
    Name = "notes-app-server"
  }
}

resource "aws_security_group" "notes_sg" {
  name = "notes-app-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}