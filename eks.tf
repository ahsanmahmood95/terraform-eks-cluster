module "eks" {
    # import module template
    source  = "terraform-aws-modules/eks/aws"
    version = "~> 21.0"
    
    #cluster info
    name               = local.name
    kubernetes_version = "1.33"
    endpoint_public_access = true
    vpc_id = module.vpc.vpc_id
    subnet_ids = module.vpc.private_subnets

    #control plan network
    control_plane_subnet_ids = module.vpc.intra_subnets

# managing nodes in cluster
   eks_managed_node_groups = {
    example = {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      instance_types = ["c7i-flex.large"]
      instance_name = "eks-test"
      attach_cluster_primary_security_group = true

      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity_type = "SPOT"
    }
  }

      tags = {
    Environment = local.env
    Terraform   = "true"
  }

}