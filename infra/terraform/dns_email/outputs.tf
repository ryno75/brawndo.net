output "hosted_zone_id" {
  value = aws_route53_zone.this.zone_id
}

output "ses_domain_identity_arn" {
  value = aws_ses_domain_identity.this.arn
}
