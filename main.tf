module "vpc" {
  source = "./modules/vpc"
  az_count-public = var.az_count-public
  az_count-private = var.az_count-private
}

