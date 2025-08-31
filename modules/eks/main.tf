resource "aws_eks_cluster" "eks_cluster" {
  name = "${var.project_name}-eks-cluster"
  role_arn = var.eks_cluster_role_arn
  version = "1.33"
  vpc_config {
    endpoint_private_access = false
    endpoint_public_access = true
    subnet_ids = [ 
        var.pub_sub1_id,
        var.pub_sub2_id,
        var.pri_sub1_id,
        var.pri_sub2_id
     ]
  }
}

resource "aws_eks_node_group" "node_group" {
  cluster_name = aws_eks_cluster.eks_cluster.name
  node_group_name = "${var.project_name}-eks-node-group"
  node_role_arn = var.eks_node_group_role_arn
  subnet_ids = [ 
      var.pri_sub1_id,
      var.pri_sub2_id
   ]
  scaling_config {
    desired_size = 2
    min_size = 2
    max_size = 2
  }
  ami_type = "AL2023_x86_64_STANDARD"
  capacity_type = "ON_DEMAND"
  disk_size = 20
  force_update_version = false
  instance_types = [ "t3.small" ]
  labels = {
    role = "${var.project_name}-Node-group-role"
    name = "${var.project_name}-node_group"
  }
  version = "1.33"
}
