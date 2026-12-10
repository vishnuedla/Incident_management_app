output "eks_cluster_sg" {
    value = aws_security_group.eks_cluster_sg.id
}

output "jump_server_sg" {
    value = aws_security_group.jump_server_sg.id
}