locals {
  ami_id        = "ami-03bb220679d2049ac"
  instance_type = "t2.micro"
  common_root_block_device = {
    delete_on_termination = true
    volume_type           = "gp3"
  }
}

resource "aws_instance" "public_instance" {
  ami                         = local.ami_id
  instance_type               = local.instance_type
  associate_public_ip_address = true
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.public_sg.id]

  root_block_device {
    delete_on_termination = local.common_root_block_device.delete_on_termination
    volume_type           = local.common_root_block_device.volume_type
    volume_size           = 8
  }

  tags = {
    Name      = "public-instance"
    CreatedBy = local.CreatedBy
  }
}

resource "aws_security_group" "public_sg" {
  name        = "public-sg"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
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

resource "aws_instance" "private_instance" {
  ami                    = local.ami_id
  instance_type          = local.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  root_block_device {
    delete_on_termination = local.common_root_block_device.delete_on_termination
    volume_type           = local.common_root_block_device.volume_type
    volume_size           = 8
  }
  tags = {
    Name      = "private-instance"
    CreatedBy = local.CreatedBy
  }
}

resource "aws_security_group" "private_sg" {
  name        = "private-sg"
  description = "Allow SSH traffic from public subnet"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [aws_subnet.public_subnet.cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
