output "public_ip" {
  description = "Public Ip of instances"
  value = module.compute.public_ip
}