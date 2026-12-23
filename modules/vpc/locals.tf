locals {
  azs-p = slice(data.aws_availability_zones.available.names,0,var.az_count-public)
}
locals {
  azs-r = slice(data.aws_availability_zones.available.names,0,var.az_count-private)
}

