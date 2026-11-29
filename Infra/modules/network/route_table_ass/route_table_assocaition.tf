resource "aws_route_table_association" "public" {
   subnet_id = var.subnet_id_public
    route_table_id = var.route_table_id_public
  
}

resource "aws_route_table_association" "private" {
    subnet_id = var.subnet_id_private
    route_table_id = var.route_table_id_private
   
}

resource "aws_route_table_association" "private2" {
 
    subnet_id = var.subnet_id_private2
    route_table_id = var.route_table_id_private2
}
