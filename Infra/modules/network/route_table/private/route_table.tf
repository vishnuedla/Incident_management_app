


resource "aws_route_table" "route_private2" {
  vpc_id = var.vpc_id

  route {

    cidr_block = "0.0.0.0/0"
    gateway_id = var.nat_gateway_id
  }

  tags = {
    Name = "private_route2"
  }
}


resource "aws_route_table" "route_private" {
  vpc_id = var.vpc_id

route {

    cidr_block = "0.0.0.0/0"
    gateway_id = var.nat_gateway_id
  }
  tags = {
    Name = "private_route"
  }
}


resource "aws_route_table" "route_public" {
  vpc_id = var.vpc_id

  route {

    cidr_block = "0.0.0.0/0"
    gateway_id = var.gateway_id
  }

  tags = {
    Name = "public_route"
  }
}
