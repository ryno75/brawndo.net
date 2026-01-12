locals {
  domain_safe = replace(var.domain, ".", "-")
}
