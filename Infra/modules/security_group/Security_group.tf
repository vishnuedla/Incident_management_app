resource "aws_security_group" "jump_server_sg" {
  name        = "jump_server_sg"
  description = "Security group for jump server"
  vpc_id      = module.network.vpc_a_id
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
