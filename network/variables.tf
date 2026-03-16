variable "cidr_block" {
  description = "CIDR Block for VPC"
  type = string
}

variable "Environment" {
  description = "The environment of deployment"
  type = string
}

variable "subnet_pub_cidr" {
    description = "Public subnet CIDR"
    type = string
}

variable "availability_zone_tail" {
  description = "az tail should only contain 'a','b','c','d'"
  type = string

  validation {
    condition = contains(["a","b","c","d"],var.availability_zone_tail)
    error_message = "Please enter something between 'a','b','c','d'"
  }
}
