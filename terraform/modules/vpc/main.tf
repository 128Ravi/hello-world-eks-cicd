
# Create VPC

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = var.environment
  }
}

# Create Internet Gateway

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

# Public Subnet 1

resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name                                    = "${var.project_name}-public-1"
    "kubernetes.io/role/elb"                = "1"
    "kubernetes.io/cluster/hello-world-eks" = "shared"
  }
}

# Public Subnet 2

resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true

  tags = {
    Name                                    = "${var.project_name}-public-2"
    "kubernetes.io/role/elb"                = "1"
    "kubernetes.io/cluster/hello-world-eks" = "shared"
  }
}

# Private Subnet 1

resource "aws_subnet" "private_1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.11.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false

  tags = {
    Name                                    = "${var.project_name}-private-1"
    "kubernetes.io/role/internal-elb"       = "1"
    "kubernetes.io/cluster/hello-world-eks" = "shared"
  }
}

# Private Subnet 2

resource "aws_subnet" "private_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.12.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = false

  tags = {
    Name                                    = "${var.project_name}-private-2"
    "kubernetes.io/role/internal-elb"       = "1"
    "kubernetes.io/cluster/hello-world-eks" = "shared"
  }
}
