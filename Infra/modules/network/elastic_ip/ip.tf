resource "aws_eip" "nat" {
  region = var.location
}