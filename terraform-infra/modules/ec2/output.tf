output "backend_instance_id" {
  description = "Backend EC2 instance ID"
  value       = aws_instance.backend.id
}

output "backend_public_ip" {
  description = "Backend EC2 public IP"
  value       = aws_instance.backend.public_ip
}

output "backend_public_dns" {
  description = "Backend EC2 public DNS"
  value       = aws_instance.backend.public_dns
}

output "backend_security_group_id" {
  description = "Backend EC2 security group ID"
  value       = aws_security_group.backend_sg.id
}

output "backend_availability_zone" {
  description = "Backend EC2 availability zone"
  value       = aws_instance.backend.availability_zone
}
