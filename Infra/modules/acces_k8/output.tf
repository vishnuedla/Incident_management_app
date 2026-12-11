output "access_entry_principal_arn" {
  value = aws_eks_access_entry.access_entry.principal_arn
}
output "access_entry_association_policy_arn" {
  value = aws_eks_access_policy_association.policy_association.policy_arn
}