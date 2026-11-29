variable "subnet_id_public" {
  description = "The ID of the public subnet to associate with the route table."
  type        = string
}
variable "route_table_id_public" {
  description = "The ID of the public route table to associate with the subnet."
  type        = string
}
variable "subnet_id_private" {
  description = "The ID of the private subnet to associate with the route table."
  type        = string
}
variable "route_table_id_private" {
  description = "The ID of the private route table to associate with the subnet."
  type        = string
}

variable "subnet_id_private2" {
  description = "The ID of the second private subnet to associate with the route table."
  type        = string
}
variable "route_table_id_private2" {
  description = "The ID of the second private route table to associate with the subnet."
  type        = string
}