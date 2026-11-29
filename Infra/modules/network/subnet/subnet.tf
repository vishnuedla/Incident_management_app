resource "aws_subnet" "vpc_a_subnet_public" {
  cidr_block = "10.0.1.0/24"
  vpc_id = var.vpc_id
}


resource "aws_subnet" "vpc_a_subnet_private"{
  vpc_id = var.vpc_id
  cidr_block = "10.0.2.0/24"
}

resource "aws_subnet" "vpc_a_subnet_private2"{
  vpc_id = var.vpc_id
  cidr_block = "10.0.3.0/24"

  tags = {
    name = "private2"
  }
}



