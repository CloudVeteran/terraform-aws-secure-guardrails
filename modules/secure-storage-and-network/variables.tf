variable "name_prefix" {
  description = "Short prefix used to name the storage and network resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the locked-down application security group is created."
  type        = string
}

variable "allowed_ingress_cidrs" {
  description = "Restricted CIDR blocks permitted to reach TCP 443. Rejects 0.0.0.0/0 and ::/0."
  type        = list(string)

  validation {
    condition     = length(var.allowed_ingress_cidrs) > 0 && !contains(var.allowed_ingress_cidrs, "0.0.0.0/0") && !contains(var.allowed_ingress_cidrs, "::/0")
    error_message = "allowed_ingress_cidrs must be non-empty and must not contain 0.0.0.0/0 or ::/0."
  }
}

variable "allowed_egress_cidr" {
  description = "Scoped CIDR block permitted for outbound TCP 443 traffic."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = var.allowed_egress_cidr != "0.0.0.0/0" && var.allowed_egress_cidr != "::/0"
    error_message = "allowed_egress_cidr must not be 0.0.0.0/0 or ::/0."
  }
}

variable "tags" {
  description = "Common tags applied to all guardrail resources."
  type        = map(string)
  default     = {}
}