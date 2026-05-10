# Public EC2 Instance
resource "aws_instance" "public" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  key_name                    = aws_key_pair.this.key_name
  vpc_security_group_ids      = [aws_security_group.public.id]
  associate_public_ip_address = true

  # Ubuntu user-data: update apt and install nginx
  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              echo "<h1>Public Server – ${var.project_name} (Ubuntu 26.04 LTS)</h1>" \
                > /var/www/html/index.html
              EOF

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    delete_on_termination = true
    encrypted             = true
  }

  tags = {
    Name = var.public_instance_name
    OS   = "Ubuntu-26.04-LTS"
    Role = "Public"
  }

  depends_on = [aws_internet_gateway.main]
}

# Bastion Host
resource "aws_instance" "bastion" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  key_name                    = aws_key_pair.this.key_name
  vpc_security_group_ids      = [aws_security_group.bastion.id]
  associate_public_ip_address = true

  # Minimal user-data: just keep packages up to date
  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get upgrade -y
              EOF

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    delete_on_termination = true
    encrypted             = true
  }

  tags = {
    Name = var.bastion_instance_name
    OS   = "Ubuntu-26.04-LTS"
    Role = "Bastion"
  }

  depends_on = [aws_internet_gateway.main]
}

# Private EC2 Instance
resource "aws_instance" "private" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.private.id
  key_name                    = aws_key_pair.this.key_name
  vpc_security_group_ids      = [aws_security_group.private.id]
  associate_public_ip_address = false  

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    delete_on_termination = true
    encrypted             = true
  }

  tags = {
    Name = var.private_instance_name
    OS   = "Ubuntu-26.04-LTS"
    Role = "Private"
  }
}
