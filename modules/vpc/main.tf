resource "aws_vpc" "vpc-main" {
  cidr_block = var.vpc-config.cidr_block
  tags = {
    Name = var.vpc-config.name
  }
}

resource "aws_subnet" "subnet" {
  vpc_id            = aws_vpc.vpc-main.id
  for_each          = var.subnet-config
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az
  tags = {
    #key={cidr,az}
    Name = each.value.name
  }
}

locals {
  public_subnet = {
    #if public=true in subnet
    for key, config in var.subnet-config : key => config if config.public
  }
  private_subnet = {
    #key={} if public is true in subnet_config
    for key, config in var.subnet-config : key => config if !config.public
  }
}

#Create igw and associate to public subnet
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.vpc-main.id
  count  = length(local.public_subnet) > 0 ? 1 : 0

}

resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.vpc-main.id
  count  = length(local.public_subnet) > 0 ? 1 : 0
  route  {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main[0].id
  }
}

resource "aws_route_table_association" "public-associate" {
  for_each = local.public_subnet
  subnet_id = aws_subnet.subnet[each.key].id
  route_table_id = aws_route_table.public_route[0].id
}