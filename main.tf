module "vpc" {
  source = "./modules/VPC"
}

module "ec2" {
  source = "./modules/EC2"
  subnet_id = module.vpc.public_subnet_id
  security_group_id = module.vpc.my_security_group_id
  iam_instance_profile = var.instance_profile_name
}