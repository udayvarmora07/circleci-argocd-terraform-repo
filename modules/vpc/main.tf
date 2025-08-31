resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr_block
  instance_tenancy = "default"
  enable_dns_hostnames = true
  enable_dns_support = true
  assign_generated_ipv6_cidr_block = false

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

data "aws_availability_zones" "availability_zones" {}

resource "aws_subnet" "pub_sub1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.pub_sub1_cidr_block
  map_public_ip_on_launch = true
  availability_zone = data.aws_availability_zones.availability_zones.names[0]

  tags = {
    "Name" = "${var.project_name}-pub-sub1"
  }
}

resource "aws_subnet" "pub_sub2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.pub_sub2_cidr_block
  map_public_ip_on_launch = true
  availability_zone = data.aws_availability_zones.availability_zones.names[1]

  tags = {
    "Name" = "${var.project_name}-pub-sub2"
  }
}

resource "aws_route_table" "pub_rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    "Name" = "${var.project_name}-pub-rt"
  }
}

resource "aws_route_table_association" "pub_rt1_association" {
  route_table_id = aws_route_table.pub_rt.id
  subnet_id = aws_subnet.pub_sub1.id
}

resource "aws_route_table_association" "pub_rt2_association" {
  route_table_id = aws_route_table.pub_rt.id
  subnet_id = aws_subnet.pub_sub2.id
}

resource "aws_subnet" "pri_sub1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.pri_sub1_cidr_block
  map_public_ip_on_launch = false
  availability_zone = data.aws_availability_zones.availability_zones.names[0]

  tags = {
    "Name" = "${var.project_name}-pri-sub1"
  }
}

resource "aws_subnet" "pri_sub2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.pri_sub2_cidr_block
  map_public_ip_on_launch = false
  availability_zone = data.aws_availability_zones.availability_zones.names[1]

  tags = {
    "Name" = "${var.project_name}-pri-sub2"
  }
}

resource "aws_eip" "eip_nat1" {
  domain = "vpc"

  tags = {
    "Name" = "${var.project_name}-eip-nat1"
  }
}

resource "aws_eip" "eip_nat2" {
  domain = "vpc"

  tags = {
    "Name" = "${var.project_name}-eip-nat2"
  }
}

resource "aws_nat_gateway" "pri_nat1" {
  allocation_id = aws_eip.eip_nat1.id
  subnet_id = aws_subnet.pub_sub1.id

  tags = {
    "Name" = "${var.project_name}-pri-nat1"
  }

  depends_on = [ aws_internet_gateway.igw ]
}

resource "aws_nat_gateway" "pri_nat2" {
  allocation_id = aws_eip.eip_nat2.id
  subnet_id = aws_subnet.pub_sub2.id

  tags = {
    "Name" = "${var.project_name}-pri-nat2"
  }

  depends_on = [ aws_internet_gateway.igw ]
}

resource "aws_route_table" "pri_rt1" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.pri_nat1.id
  }

  tags = {
    "Name" = "${var.project_name}-pri-rt1"
  }
}

resource "aws_route_table_association" "pri_rt1_association" {
  route_table_id = aws_route_table.pri_rt1.id
  subnet_id = aws_subnet.pri_sub1.id
}

resource "aws_route_table" "pri_rt2" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.pri_nat2.id
  }

  tags = {
    "Name" = "${var.project_name}-pri-rt2"
  }
}

resource "aws_route_table_association" "pri_rt2_association" {
  route_table_id = aws_route_table.pri_rt2.id
  subnet_id = aws_subnet.pri_sub2.id
}
