locals {
  region = var.Environment == "prod" ? "us-east-1" : "us-east-2"
}

resource "aws_vpc" "vpc" {
  cidr_block = var.cidr_block
  enable_dns_hostnames = true
  enable_dns_support = true   

tags = {
  Name = "${var.Environment}-1"
  environment = var.Environment
}
}

resource "aws_subnet" "subnet_pub" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.subnet_pub_cidr  
map_public_ip_on_launch = true 
availability_zone = "${local.region}${var.availability_zone_tail}"

tags = {
  Name = "${var.Environment}-1"
  environment = var.Environment
}
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
  Name = "${var.Environment}-1"
  environment = var.Environment
}
}

resource "aws_route_table" "rt_internet" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
      Name = "${var.Environment}-1"
      environment = var.Environment
  }
}

resource "aws_route_table_association" "rt_assc" {
  subnet_id = aws_subnet.subnet_pub.id
  route_table_id = aws_route_table.rt_internet.id
}