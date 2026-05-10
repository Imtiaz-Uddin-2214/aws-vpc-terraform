# Required Outputs 
output "public_ec2_public_ip" {
  description = "Public IPv4 address of the public EC2 instance"
  value       = aws_instance.public.public_ip
}

output "private_ec2_private_ip" {
  description = "Private IPv4 address of the private EC2 instance"
  value       = aws_instance.private.private_ip
}

output "bastion_host_public_ip" {
  description = "Public IPv4 address of the bastion host"
  value       = aws_instance.bastion.public_ip
}

output "ssh_private_key_path" {
  description = "Local path where the generated SSH private key (.pem) is stored"
  value       = local_sensitive_file.private_key.filename
}

# SSH Commands (Ubuntu user)
output "ssh_to_public_instance" {
  description = "SSH to public EC2 instance (Ubuntu user)"
  value       = "ssh -i ${local_sensitive_file.private_key.filename} ubuntu@${aws_instance.public.public_ip}"
}

output "ssh_to_bastion" {
  description = "SSH to bastion host (Ubuntu user)"
  value       = "ssh -i ${local_sensitive_file.private_key.filename} ubuntu@${aws_instance.bastion.public_ip}"
}

output "ssh_to_private_via_bastion" {
  description = "One-command ProxyJump through bastion → private instance (Ubuntu user)"
  value       = "ssh -i ${local_sensitive_file.private_key.filename} -J ubuntu@${aws_instance.bastion.public_ip} ubuntu@${aws_instance.private.private_ip}"
}

# Infrastructure IDs
output "vpc_id" {
  description = "ID of the custom VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

output "public_security_group_id" {
  description = "ID of the public security group"
  value       = aws_security_group.public.id
}

output "private_security_group_id" {
  description = "ID of the private security group"
  value       = aws_security_group.private.id
}

output "bastion_security_group_id" {
  description = "ID of the bastion security group"
  value       = aws_security_group.bastion.id
}
