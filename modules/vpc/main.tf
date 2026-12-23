# VPC
resource "aws_vpc" "practice_vpc" {
cidr_block = "10.0.0.0/16" 
tags = {
  Name = "My Practice VPC"
}
}
# PUBLIC SUBNET
resource "aws_subnet" "public-subnets" {
  # count = length(data.aws_availability_zones.available.names) # dont forget names here !
  # count = 2
   count = length(local.azs-p)
  vpc_id = aws_vpc.practice_vpc.id
  cidr_block = "10.0.${count.index+1}.0/24"
  map_public_ip_on_launch = true
  # availability_zone =  data.aws_availability_zones.available.names[count.index] # dont forget .names here !
  availability_zone = local.azs-p[count.index]
  tags = {
    Name = "My public subnet-${count.index+1}"
  }
}

# PRIVATE SUBNET
resource "aws_subnet" "private-subnets" {
  # count = length(data.aws_availability_zones.available.names) # dont forget .names here !
  count = length(local.azs-r)
  vpc_id = aws_vpc.practice_vpc.id
  cidr_block = "10.0.${(count.index+1)*10}.0/24"
  # map_public_ip_on_launch = true
  # availability_zone =  data.aws_availability_zones.available.names[count.index] # dont forget .names here !
  availability_zone = local.azs-r[count.index]
  tags = {
    Name = "My Private subnet-${count.index+1}"
  }
}

# INTERNET GATEWAY
resource "aws_internet_gateway" "IGW" {
  vpc_id = aws_vpc.practice_vpc.id
  tags = {
    Name = "My Internet Gateway"
  }
}
# ROUTE TABLE
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.practice_vpc.id
  route  {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.IGW.id
  }
  tags = {
    Name = "My route table" # to route traffic outsite
    }
  }
# ROUTE TABLE ASSOCIATION
resource "aws_route_table_association" "my_rta" {
  count = length(aws_subnet.public-subnets) # how many subnets we have will be the count
  subnet_id = aws_subnet.public-subnets[count.index].id
  route_table_id = aws_route_table.public_rt.id
}