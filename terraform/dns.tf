resource "aws_route53_zone" "subdomain" {
  name = "${var.subdomain}.${var.domain_name}"
}

resource "aws_route53_record" "web_dns" {
  zone_id = aws_route53_zone.subdomain.zone_id
  name    = "web"
  type    = "A"
  ttl     = 300
  records = [aws_instance.web_server.public_ip]
}

resource "aws_route53_record" "app_dns" {
  zone_id = aws_route53_zone.subdomain.zone_id
  name    = "app"
  type    = "A"
  ttl     = 300
  records = [aws_instance.app.public_ip]
}
