output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.techcorp_vpc.id
}

output "load_balancer_dns_name" {
  description = "DNS name of the load balancer"
  value       = aws_lb.web_alb.dns_name
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_instance.bastion.public_ip
}

output "web_server_private_ips" {
  description = "Private IPs of web servers — use these to SSH into them from the bastion"
  value       = aws_instance.web[*].private_ip
}

output "db_server_private_ip" {
  description = "Private IP of the DB server — use this to SSH into it from the bastion"
  value       = aws_instance.db.private_ip
}