# =====================================
# KEY PAIR
# =====================================

resource "aws_key_pair" "terraform_key_pair" {
  key_name   = "terraform_key_ec2"
  public_key = file("terra-key-ec2.pub")
}

# =====================================
# DEFAULT VPC
# =====================================

resource "aws_default_vpc" "default" {

  tags = {
    Name = "Default VPC"
  }
}

# =====================================
# SECURITY GROUP
# =====================================

resource "aws_security_group" "my_security_group" {

  name        = "my_security_group"
  description = "Allow SSH, HTTP and Port 8000"
  vpc_id      = aws_default_vpc.default.id

  # SSH

  ingress {
    description = "Allow SSH"

    from_port = 22
    to_port   = 22

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  # HTTP

  ingress {
    description = "Allow HTTP"

    from_port = 80
    to_port   = 80

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  # Application Port

  ingress {
    description = "Allow Port 8000"

    from_port = 8000
    to_port   = 8000

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  # Outbound

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = {
    Name = "my_security_group"
  }
}

# =====================================
# EC2 INSTANCE
# =====================================

resource "aws_instance" "my_ec2_instance" {

  ami           = var.ec2_ami_id
  instance_type = var.ec2_instance_type
  user_data     = file("install_nginx.sh")
  key_name = aws_key_pair.terraform_key_pair.key_name

  vpc_security_group_ids = [
    aws_security_group.my_security_group.id
  ]

  root_block_device {

    volume_size = var.ec2_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = var.ec2_instance_name
  }
}