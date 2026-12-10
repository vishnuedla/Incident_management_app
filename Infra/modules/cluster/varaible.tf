variable "subnet_id" {
  description = "The ID of the subnet to launch the EKS cluster in."
  type        = string
  
}

variable "subnet2_id" {
  description = "The ID of the second subnet to launch the EKS cluster in."
  type        = string
}
variable "public_subnet_id" {
  description = "The ID of the public subnet to launch the EKS cluster in."
  type        = string
}

variable "security_group_id" {
  description = "The ID of the security group to associate with the EKS cluster."
  type        = string
}