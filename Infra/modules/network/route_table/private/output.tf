

output "route_table_private" {
  value = aws_route_table.route_private.id
}

output "route_table_private2" {
  value = aws_route_table.route_private2.id
}

output "public_route_table" {
  value = aws_route_table.route_public.id
}