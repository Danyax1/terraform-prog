variable "aws_region" {
  default = "us-east-1"
}

variable "domain_name" {
  description = "Main Cloudflare domain"
}

variable "subdomain" {
  default = "aws"
}

variable "cloudflare_api_token" {
  sensitive = true
}

variable "key_name" {
  description = "Existing AWS key pair name"
}
