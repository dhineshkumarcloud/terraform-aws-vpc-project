resource "aws_vpc" "network" {

  cidr_block = var.vpc_cidr

  enable_dns_support = true

  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-${var.environment}-vpc"
  }
}

resource "aws_subnet" "public_subnet_1" {

  vpc_id = aws_vpc.network.id

  cidr_block = var.public_subnet_1_cidr

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-${var.environment}-public-subnet-1"
  }
}

resource "aws_subnet" "public_subnet_2" {
    vpc_id = aws_vpc.network.id
    cidr_block = var.public_subnet_2_cidr
    availability_zone = "ap-south-1b"
    map_public_ip_on_launch = true
    tags = {
        Name = "${var.project_name}-${var.environment}-public_subnet_2"
    }
}

resource "aws_subnet" "private_subnet_1" {
    vpc_id = aws_vpc.network.id
    cidr_block = var.private_subnet_1_cidr
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.project_name}-${var.environment}-private_subnet_1"
    }
}

resource "aws_subnet" "private_subnet_2" {
    vpc_id = aws_vpc.network.id
    cidr_block = var.private_subnet_2_cidr
    availability_zone = "ap-south-1b"
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.project_name}-${var.environment}-private_subnet_2"
    }
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.network.id

    tags = {
        Name = "${var.project_name}-${var.environment}-igw"
    }
}

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.network.id

  route {
    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-public-rt"
  }
}

resource "aws_route_table_association" "public_subnet_1" {

  subnet_id = aws_subnet.public_subnet_1.id

  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_subnet_2" {

  subnet_id = aws_subnet.public_subnet_2.id

  route_table_id = aws_route_table.public.id
}

resource "aws_eip" "nat" {

  domain = "vpc"

  tags = {
    Name = "${var.project_name}-${var.environment}-nat-eip"
  }
}

resource "aws_nat_gateway" "nat" {

  allocation_id = aws_eip.nat.id

  subnet_id = aws_subnet.public_subnet_1.id

  tags = {
    Name = "${var.project_name}-${var.environment}-nat"
  }

  depends_on = [
    aws_internet_gateway.igw
  ]
}

resource "aws_route_table" "private" {

  vpc_id = aws_vpc.network.id

  route {

    cidr_block = "0.0.0.0/0"

    nat_gateway_id = aws_nat_gateway.nat.id

  }

  tags = {
    Name = "${var.project_name}-${var.environment}-private-rt"
  }
}

#Associate Private Subnets
#Private Subnet 1

resource "aws_route_table_association" "private_subnet_1" {

  subnet_id = aws_subnet.private_subnet_1.id

  route_table_id = aws_route_table.private.id
}

#Private Subnet 2

resource "aws_route_table_association" "private_subnet_2" {

  subnet_id = aws_subnet.private_subnet_2.id

  route_table_id = aws_route_table.private.id
}