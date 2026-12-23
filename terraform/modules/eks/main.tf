
resource "aws_eks_cluster" "hello_world" {
  name     = "${var.project_name}-eks"
  role_arn = var.cluster_role_arn
  version  = "1.35"

  vpc_config {
    subnet_ids = var.private_subnet_ids

    endpoint_private_access = true
    endpoint_public_access  = true
  }

  tags = {
    Name        = "${var.project_name}-eks"
    Environment = "Development"
    Project     = var.project_name
  }
}
