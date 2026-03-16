output "sg_id" {
  description = "The SG ID"
  value = aws_security_group.sg_ssh_http.id
}