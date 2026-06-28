module "vpc" {
  source = "../../modules/vpc"
}

module "iam" {
  source = "../../modules/iam"
}

module "s3" {
  source = "../../modules/s3"
}

module "alb" {
  source = "../../modules/alb"

  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "../../modules/ec2"

  vpc_id = module.vpc.vpc_id

  target_group_arn = module.alb.target_group_arn
}

module "rds" {
  source = "../../modules/rds"

  vpc_id = module.vpc.vpc_id
}