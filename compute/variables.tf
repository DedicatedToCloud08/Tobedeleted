variable "environment" {
  description = "The environment for this deployment"
  type = string
}

variable "public_key_path" {
    description = "Path to public key of this deployment"
  type = string
}

variable "instances" {
  description = "For each for multiple instances and specific requirements"
  type = map(string)
}

variable "sg_id" {
  description = "SG_ID input from Security Module"
  type = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type = string
}