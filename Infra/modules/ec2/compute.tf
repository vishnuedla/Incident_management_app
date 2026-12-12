
resource "aws_instance" "jump_server" {
    ami = "ami-02f853b31ccb5871f" 
    instance_type = "t3.micro"
    subnet_id = var.subnet_id
    key_name = var.key_name
    associate_public_ip_address = true
     security_groups = [var.security_group_id]
     lifecycle {
        ignore_changes = [security_groups]
}
}