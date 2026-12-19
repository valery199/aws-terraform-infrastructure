
output "vpc_id" {
  description = "AWS VPC ID"
  value       = module.network.vpc_id
}

output "application_url" {
  description = "Web application URL"
  value       = "http://${module.web.alb_dns_name}"
}

output "ec2_instance_ids" {
  description = "Web server instance IDs"
  value       = module.web.instance_ids
}
