variable "cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "name" {
  description = "VPC name"
  type        = string
  default     = "terraform-vpc"
}

variable "public_subnets" {
  description = "Public subnet CIDRs"
  type        = list(string)
}

variable "private_subnets" {
  description = "Private subnet CIDRs"
  type        = list(string)
}