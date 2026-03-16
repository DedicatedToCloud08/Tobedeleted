locals {
  termination_protection = var.environment == "prod" ? true : false
}

data "aws_ami" "amazon" {
  most_recent = true
  owners = [ "amazon" ]

  filter {
    name = "name"
    values = [ "amzn2-ami-hvm-*-x86_64-gp2" ]
  }

  filter {
    name = "state"
    values = [ "available" ]
  }
}

resource "aws_key_pair" "key_pair" {
  key_name = "${var.environment}-key"
  public_key = file(var.public_key_path)
}

resource "aws_instance" "ec2_instance" {
  for_each = var.instances
  ami = data.aws_ami.amazon.id
  instance_type = each.value
  disable_api_termination = local.termination_protection
  vpc_security_group_ids = [ var.sg_id ]
 # associate_public_ip_address = true     ----- Is redundant as subnet already does this
  key_name = aws_key_pair.key_pair.key_name
  subnet_id = var.subnet_id
  user_data = <<-EOF
  #!/bin/bash
  yum update -y
  amazon-linux-extras install nginx1 -y
  systemctl start nginx
  systemctl enable nginx
  EOF

  tags = {
    Name = each.key
    environment = var.environment
  }
}