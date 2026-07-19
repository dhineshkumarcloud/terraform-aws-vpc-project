module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = "10.0.0.0/16"

  public_subnet_1_cidr = "10.0.1.0/24"
  public_subnet_2_cidr = "10.0.2.0/24"

  private_subnet_1_cidr = "10.0.101.0/24"
  private_subnet_2_cidr = "10.0.102.0/24"

  project_name = "terraform-learning"
  environment  = "dev"
}

module "security_group" {

  source = "./modules/security-group"

  vpc_id = module.vpc.vpc_id

  project_name = "terraform-learning"

  environment = "dev"

}
