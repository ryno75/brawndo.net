############################
# Route53 Hosted Zone
############################

# Imported from existing zone: Z3DVY16K8L83U4
resource "aws_route53_zone" "this" {
  name        = var.domain
}

resource "aws_route53_record" "ses_verification" {
  zone_id = aws_route53_zone.this.zone_id
  name    = "_amazonses.${var.domain}"
  type    = "TXT"
  ttl     = 600
  records = [aws_ses_domain_identity.this.verification_token]
}

resource "aws_ses_domain_identity_verification" "this" {
  domain = aws_ses_domain_identity.this.domain
}

############################
# MX Records
############################

resource "aws_route53_record" "mx" {
  zone_id = aws_route53_zone.this.zone_id
  name    = var.domain
  type    = "MX"
  ttl     = 300

  records = [
    "10 inbound-smtp.${var.region}.amazonaws.com"
  ]
}

resource "aws_route53_record" "mail_from_mx" {
  zone_id = aws_route53_zone.this.zone_id
  name    = "mail.${var.domain}"
  type    = "MX"
  ttl     = 300

  records = [
    "10 feedback-smtp.${var.region}.amazonses.com"
  ]
}

resource "aws_route53_record" "mail_from_spf" {
  zone_id = aws_route53_zone.this.zone_id
  name    = "mail.${var.domain}"
  type    = "TXT"
  ttl     = 300

  records = [
    "v=spf1 include:amazonses.com -all"
  ]
}

############################
# SPF/DKIM Records
############################

resource "aws_route53_record" "spf" {
  zone_id = aws_route53_zone.this.zone_id
  name    = var.domain
  type    = "TXT"
  ttl     = 300

  records = [
    "v=spf1 include:amazonses.com ~all"
  ]
}

resource "aws_route53_record" "dkim" {
  # Hard-coded because we can't reference the non-deterministic dkim_tokens as a count or for_each value
  count = 3

  zone_id = aws_route53_zone.this.zone_id
  name    = "${aws_ses_domain_dkim.this.dkim_tokens[count.index]}._domainkey.${var.domain}"
  type    = "CNAME"
  ttl     = 300

  records = [
    "${aws_ses_domain_dkim.this.dkim_tokens[count.index]}.dkim.amazonses.com"
  ]
}
