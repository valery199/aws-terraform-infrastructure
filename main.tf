
module "network" {
  source = "./modules/network"

  vpc_cidr    = var.vpc_cidr
  environment = var.environment
}

module "web" {
  source = "./modules/web"

  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
  instance_type      = var.instance_type
  environment        = var.environment
}

