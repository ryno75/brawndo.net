variable "domain" {
  description = "Domain to receive email for"
  type        = string
  default     = "brawndo.net"
}

variable "email_forwards" {
  description = "Map of local-part to destination email address"
  type        = map(string)

  default = {
    ryan = "ryno75@gmail.com"
  }
}

variable "region" {
  description = "AWS region for SES (must match MX endpoint)"
  type        = string
  default     = "us-west-2"
}
