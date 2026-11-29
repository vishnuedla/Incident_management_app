output "public_subnet_id" {
  value = aws_subnet.vpc_a_subnet_public.id
}
output "private_subnet_id" {
  value = aws_subnet.vpc_a_subnet_private.id
}
output "private2_subnet_id" {
  value = aws_subnet.vpc_a_subnet_private2.id
}