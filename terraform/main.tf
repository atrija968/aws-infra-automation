module "vpc" {
  source         = "./modules/vpc"
  project_name   = var.project_name
  vpc_cidr       = var.vpc_cidr
  public_subnets = var.public_subnets
}

module "iam" {
  source       = "./modules/iam"
  project_name = var.project_name
}

module "ec2" {
  source               = "./modules/ec2"
  project_name         = var.project_name
  instance_type        = var.instance_type
  key_name             = var.key_name
  public_subnet_ids    = module.vpc.public_subnet_ids
  web_sg_id            = module.vpc.web_sg_id
  iam_instance_profile = module.iam.instance_profile_name
  asg_min_size         = var.asg_min_size
  asg_max_size         = var.asg_max_size
  asg_desired_capacity = var.asg_desired_capacity
}

module "alb" {
  source            = "./modules/alb"
  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.vpc.alb_sg_id
  target_port       = 80
  asg_name          = module.ec2.asg_name
}
