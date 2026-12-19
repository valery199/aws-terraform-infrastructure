
output "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = aws_lb.web.dns_name
}

output "instance_ids" {
  description = "EC2 instance IDs"
  value       = aws_instance.web[*].id
}
