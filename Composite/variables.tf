variable "cidr_block" {
  description = "cidr block"
  type = string
}

variable "environment" {
   description = "envrionment"
  type = string
  validation {
    condition = contains(["prod","dev"], var.environment)
    error_message = "Please enter 'prod' or 'dev'. Thanks"
  }
}

variable "subnet_pub_cidr" {
    description = "subnet cidr block"
  type = string
}

variable "availability_zone_tail" {
  description = "availability_zone_tail has validation - az tail should only contain 'a','b','c','d' "
  type = string
  default = "a"
}

variable "mypc" {
  description = "My PC IP for SHH and HTTP checks"
  type = string
}

variable "instances" {
  description = "For each implementation for working with muyltiple instances and avoid indexing"
  type = map(string)
}

variable "public_key_path" {
    description = "Path to public key that you will create. Remember the naming should be env-key*"
    type = string
}