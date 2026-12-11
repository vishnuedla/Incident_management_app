resource "aws_efs_file_system" "incident_management_efs" {
  creation_token = "incident-management-efs"

  tags = {
    Name = "IncidentManagementEFS"
  }
}

resource "aws_efs_mount_target" "incident_management_efs" {
  file_system_id  = aws_efs_file_system.incident_management_efs.id
   subnet_id       = var.subnet1
}

resource "aws_efs_mount_target" "incident_management_efs2" {
  file_system_id  = aws_efs_file_system.incident_management_efs.id
  subnet_id       = var.subnet2
}