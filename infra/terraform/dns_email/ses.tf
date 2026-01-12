############################
# SES Domain Identity
############################

resource "aws_ses_domain_identity" "this" {
  domain = var.domain
}

resource "aws_ses_domain_mail_from" "this" {
  domain           = aws_ses_domain_identity.this.domain
  mail_from_domain = "mail.${var.domain}"
}

############################
# SES Receipt Rule Set
############################

resource "aws_ses_receipt_rule_set" "this" {
  rule_set_name = "${var.domain}-inbound"
}

resource "aws_ses_active_receipt_rule_set" "this" {
  rule_set_name = aws_ses_receipt_rule_set.this.rule_set_name
}

############################
# SES Receipt Rules (one per address)
############################
resource "aws_ses_receipt_rule" "inbound" {
  name          = "email-forwarding"
  rule_set_name = aws_ses_receipt_rule_set.this.rule_set_name
  enabled       = true
  scan_enabled  = true

  recipients = [var.domain]

  lambda_action {
    function_arn    = aws_lambda_function.forwarder.arn
    invocation_type = "Event"
    position        = 1
  }

  stop_action {
    scope    = "RuleSet"
    position = 2
  }

  depends_on = [
    aws_lambda_permission.allow_ses
  ]
}

########
# DKIM
########

resource "aws_ses_domain_dkim" "this" {
  domain = aws_ses_domain_identity.this.domain
}
