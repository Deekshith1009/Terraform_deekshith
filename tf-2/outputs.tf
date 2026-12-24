output "frontend_url" {
  value = "http://${aws_instance.frontend.public_ip}:3000"
}

output "backend_url" {
  value = "http://${aws_instance.backend.public_ip}:5000/api/items"
}