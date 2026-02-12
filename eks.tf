#------------------------------------------------------------------------------
# EKS Cluster
#------------------------------------------------------------------------------
resource "aws_eks_cluster" "eks_cluster" {
  name     = var.eks_cluster_name
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = var.eks_version

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }

  vpc_config {
    subnet_ids = [
      aws_subnet.public_subnet01.id,
      aws_subnet.public_subnet02.id,
      aws_subnet.private_subnet01.id,
      aws_subnet.private_subnet02.id
    ]

    security_group_ids      = [aws_security_group.eks_cluster_sg.id]
    endpoint_private_access = true
    endpoint_public_access  = true
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_policy1,
    aws_iam_role_policy_attachment.eks_cluster_policy2
  ]

  tags = {
    Name = var.eks_cluster_name
  }
}

#------------------------------------------------------------------------------
# Launch Template 
#------------------------------------------------------------------------------
resource "aws_launch_template" "eks_nodes_lt" {
  name_prefix   = "eks-node-lt-"
  instance_type = var.node_instance_type

  vpc_security_group_ids = [aws_security_group.eks_node_sg.id]

  key_name = var.ec2_ssh_keypair_name

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = var.node_volume_size   
      volume_type           = "gp3"
      delete_on_termination = true
      encrypted             = true
    }
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.vpc_prefix}-eks-node"
    }
  }
}

#------------------------------------------------------------------------------
# EKS Managed Node Group
#------------------------------------------------------------------------------
resource "aws_eks_node_group" "eks_nodes" {
  cluster_name    = aws_eks_cluster.eks_cluster.name
  node_group_name = var.eks_node_gp_name
  node_role_arn   = aws_iam_role.eks_node_role.arn

  subnet_ids = [
    aws_subnet.private_subnet01.id,
    aws_subnet.private_subnet02.id
  ]

  scaling_config {
    desired_size = var.desired_capacity
    max_size     = var.max_capacity
    min_size     = var.min_capacity
  }

  launch_template {
    id      = aws_launch_template.eks_nodes_lt.id
    version = "$Latest"
  }

  depends_on = [
    aws_eks_cluster.eks_cluster
  ]

  tags = {
    Name = "${var.vpc_prefix}-eks-nodegroup"
  }
}
