variable "project_name" {
  type        = string
  description = "Resource-name prefix and Project tag value."
}

variable "environment" {
  type        = string
  description = "Logical environment name; Environment tag value."
}

variable "domain_name" {
  type        = string
  description = "Site domain. The server may write its DNS certificate-check record."
}

variable "vpc_id" {
  type        = string
  description = "VPC in which to create the security groups. Passed from module.network.vpc_id."

  validation {
    condition     = startswith(var.vpc_id, "vpc-")
    error_message = "vpc_id must begin with 'vpc-'."
  }
}
