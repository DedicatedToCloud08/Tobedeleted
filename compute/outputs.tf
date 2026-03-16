output "public_ip" {
  description = "Public Ips"
  value = values(aws_instance.ec2_instance)[*].public_ip
}