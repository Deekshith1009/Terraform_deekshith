output "app_url" {
  value = "http://${aws_lb.main.dns_name}"
}

output "ecr_urls" {
  value = { for k, r in aws_ecr_repository.app : k => r.repository_url }
}
