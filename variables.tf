# General
variable "aws_region" {
  description = "AWS region to deploy EKS cluster"
  type        = string
  default     = ""
}

variable "aws_profile" {
  description = "AWS CLI profile name"
  type        = string
  default     = "" 
}

# VPC
variable "vpc_address_space" {
  description = "CIDR block for the VPC"
  type        = string
  default     = ""
}

variable "vpc_prefix" {
  description = "Prefix for naming VPC resources"
  type        = string
  default     = ""
}

variable "vpc_environment" {
  description = "Environment name"
  type        = string
  default     = ""
}

variable "vpc_public_subnet_cidr" {
  type        = list(string)
  description = "List of public subnet CIDRs."
}

variable "vpc_private_subnet_cidr" {
  type        = list(string)
  description = "List of private subnet CIDRs."
}

# EKS Config

variable "eks_version" {
  type        = string
  default     = ""   
  description = "EKS Kubernetes version"
}

variable "eks_cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = ""
  
}

variable "eks_node_gp_name" {
  description = "Name of the EKS node group"
  type        = string
  default     = ""
  
}

variable "node_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = ""
}

variable "desired_capacity" {
  description = "Desired number of worker nodes"
  type        = number
}

variable "max_capacity" {
  description = "Maximum number of worker nodes"
  type        = number
}

variable "min_capacity" {
  description = "Minimum number of worker nodes"
  type        = number
}

variable "node_volume_size" {
  description = "Disk size in GB for worker nodes"
  type        = number
}

variable "ec2_ssh_keypair_name" {
  type        = string
  description = "Name of an existing EC2 key pair for SSH access"
  default     = "Interview-DevOps-Key" 

}