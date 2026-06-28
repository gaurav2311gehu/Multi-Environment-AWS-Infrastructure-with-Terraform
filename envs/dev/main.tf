module "vpc" {
  source          = "../../modules/vpc"
  env             = "dev"
  cidr_block      = var.cidr_block
  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "rds" {
  source         = "../../modules/rds"
  env            = "dev"
  instance_class = var.rds_instance_class
  multi_az       = false
  subnet_ids     = module.vpc.private_subnets
  vpc_id         = module.vpc.vpc_id
  allowed_sg_id  = module.ec2.sg_id
}