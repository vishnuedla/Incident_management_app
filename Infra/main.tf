module "aws_vpc" {
  source = "./modules/network/vpc"
}

module "aws_subnet" {
  source = "./modules/network/subnet"
  vpc_id = module.aws_vpc.vpc_id
}

module "aws_internet_gateway" {
  source = "./modules/network/internet_gateway"
  vpc_id = module.aws_vpc.vpc_id
}



module "aws_route_table" {
  source         = "./modules/network/route_table/private"
  vpc_id         = module.aws_vpc.vpc_id
  gateway_id     = module.aws_internet_gateway.internet_gateway
  nat_gateway_id = module.aws_nat_gateway.nat

}


module "aws_route_table_association" {
  source                  = "./modules/network/route_table_ass"
  subnet_id_public        = module.aws_subnet.public_subnet_id
  route_table_id_public   = module.aws_route_table.public_route_table
  subnet_id_private       = module.aws_subnet.private_subnet_id
  route_table_id_private  = module.aws_route_table.route_table_private
  subnet_id_private2      = module.aws_subnet.private2_subnet_id
  route_table_id_private2 = module.aws_route_table.route_table_private2
}

module "aws_key_pair" {
  source = "./modules/key_pair"
}

module "aws_ec2" {
  source            = "./modules/ec2"
  subnet_id         = module.aws_subnet.public_subnet_id
  key_name          = module.aws_key_pair.key_pair
  security_group_id = module.aws_security_group.jump_server_sg
}

module "aws_eip" {
  source   = "./modules/network/elastic_ip"
  location = "ap-south-1"
}

module "aws_nat_gateway" {
  source        = "./modules/network/nat"
  subnet_id     = module.aws_subnet.public_subnet_id
  allocation_id = module.aws_eip.elastic_ip
}


module "aws_security_group" {
  source = "./modules/security_group"
  vpc_id = module.aws_vpc.vpc_id
}


module "aws_eks" {
  source            = "./modules/cluster"
  subnet_id         = module.aws_subnet.private_subnet_id
  subnet2_id        = module.aws_subnet.private2_subnet_id
  security_group_id = module.aws_security_group.eks_cluster_sg
}

module "aws_access_k8" {
  source       = "./modules/acces_k8"
  cluster_name = module.aws_eks.eks-cluster_name
}


module "aws_efs_filesystem" {
  source  = "./modules/storage"
  subnet1 = module.aws_subnet.private_subnet_id
  subnet2 = module.aws_subnet.private2_subnet_id
}
module "aws_efs_mount_targets" {
  source  = "./modules/storage"
  subnet1 = module.aws_subnet.private_subnet_id
  subnet2 = module.aws_subnet.private2_subnet_id
}