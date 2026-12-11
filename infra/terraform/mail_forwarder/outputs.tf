output "name_servers" {
  description = "Route 53 name servers for any domains where a new hosted zone was created."
  value       = module.mail_forwarder.name_servers
}

output "archive_bucket_name" {
  description = "Name of the S3 archive bucket storing raw inbound emails."
  value       = module.mail_forwarder.archive_bucket_name
}

output "lambda_function_arn" {
  description = "ARN of the email forwarder Lambda function."
  value       = module.mail_forwarder.lambda_function_arn
}

output "kms_key_arn" {
  description = "ARN of the KMS key encrypting the mail archive bucket."
  value       = module.mail_forwarder.kms_key_arn
}
