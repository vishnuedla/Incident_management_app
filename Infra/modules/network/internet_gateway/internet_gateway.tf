resource "aws_internet_gateway" "vpc_a" {
    vpc_id = var.vpc_id
  tags = {
    Name = "internetgateway"
  }
}