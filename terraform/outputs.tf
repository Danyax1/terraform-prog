output "web_ip" {
  value = aws_instance.web_server.public_ip
}

output "app_ip" {
  value = aws_instance.app.public_ip
}

output "name_servers" {
  value = aws_route53_zone.subdomain.name_servers
}
