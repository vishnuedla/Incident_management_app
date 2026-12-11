resource "aws_eks_access_entry" "access_entry" {
  cluster_name  = var.cluster_name
  principal_arn     = "arn:aws:iam::555796701620:user/Terrform"
  type              = "STANDARD"
}

resource "aws_eks_access_policy_association" "policy_association" {
  depends_on = [aws_eks_access_entry.access_entry]
  cluster_name  = var.cluster_name
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = "arn:aws:iam::555796701620:user/Terrform"

  access_scope {
    type       = "cluster"
  }
}