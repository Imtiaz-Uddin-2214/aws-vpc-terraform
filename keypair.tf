# 1. Generate a 4096-bit RSA private key in memory
resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# 2. Write the private key to the local filesystem
resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.this.private_key_pem
  filename        = pathexpand(var.private_key_path)
  file_permission = "400"
}

# 3. Upload the public key to AWS as a Key Pair
resource "aws_key_pair" "this" {
  key_name   = var.key_name
  public_key = tls_private_key.this.public_key_openssh

  tags = {
    Name = var.key_name
  }
}
