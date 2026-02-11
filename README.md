# Deploying Private EKS with Terraform

## Overview

This project deploys EKS cluster using Terraform. It provisions a VPC (public + private subnets), NAT/IGW, route tables, IAM roles, security groups, an EKS control plane and a managed node group.

- Worker nodes run in private subnets; Services of type `LoadBalancer` will provision AWS CLB in public subnets  so pods can be reached from the internet.


## Components (files)

- `vpc.tf` — VPC, subnets, IGW, NAT gateway, route tables and associations.
- `data.tf` — AWS availability zones data source.
- `variables.tf` — module variables and default values.
- `IAM-role.tf` — IAM roles and policy attachments for EKS control plane and nodes.
- `security-groups.tf` — control-plane and node security groups and rules.
- `eks.tf` — `aws_eks_cluster` and `aws_eks_node_group` resources.
- `main.tf` — provider config and outputs (kubeconfig snippet).
- manifests - k8s manifests

## Prerequisites

- Terraform >= 1.0
- AWS CLI configured and a profile with permissions to create VPC, IAM, EC2, EKS, ELB, etc.
- kubectl installed

## variable highlights

Configure AWS profile/region etc via `terraform.tfvars` and Create Manually SSH-Key-Pair (Interview-DevOps-Key) in advance. 

## Deploy

1. Initialize Terraform

   terraform init

2. Plan (example overriding profile/region)

   terraform plan 

3. Apply

   terraform apply 

4. Configure .kubeconfig

```bassh

   aws eks update-kubeconfig --name Interview-DevOps --region ap-southeast-1 --profile master-console-adm (your aws profile)

```

5. (Optional) Deploy k8s manifest under manifests

   kubectl apply -f deployment.yml

## Accessing the productpage (LoadBalancer)

- `deployment.yml` contains a `Service` named `user-mgmt-clb` with `type: LoadBalancer`. When the service provisions, it will create an AWS Classic Load Balancer.

- Check status and external IP:
```bash
  kubectl get all -n  user-management-ns
  kubectl get endpoints svc user-management-clb -n  user-management-ns
```

## Cleanup

terraform destroy 

# Results

1. Terraform Complete status
![alt text](assets/tf-complete-resutl.png)

2. Update-Kubeconfig and Verify Node Status
![alt text](assets/update-kubeconfig-node-status.png)

3. Verify default namespaces
![alt text](assets/check-ns-status.png)

4. Deployed manifest
![alt text](assets/deploy-manifests.png)

5. Verify deployment results
![alt text](assets/verify-pod-clb.png)

6. All serverice status 
![alt text](assets/all-results.png)

7. AWS CLB Status
![alt text](assets/aws-clb.png)

8. AWS VPC Status
![alt text](assets/vpc-status.png)

9. AWS Console Node Status
![alt text](assets/node-status.png)

10. AWS EKS Status
![alt text](assets/eks-status.png)

11. Application Status

![alt text](assets/application-status.png)


## Thanks You