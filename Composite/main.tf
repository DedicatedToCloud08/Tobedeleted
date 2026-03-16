module "network" {
  source = "../network"
  cidr_block = var.cidr_block
  Environment = var.environment
  subnet_pub_cidr = var.subnet_pub_cidr
  availability_zone_tail = var.availability_zone_tail
}

module "security" {
  source = "../security"
  vpc_id = module.network.vpc_id
  environment = var.environment
  mypc = var.mypc
}

module "compute" {
    source = "../compute"
    environment = var.environment
    public_key_path = var.public_key_path
    instances = var.instances
    sg_id = module.security.sg_id
    subnet_id = module.network.subnet_id
}