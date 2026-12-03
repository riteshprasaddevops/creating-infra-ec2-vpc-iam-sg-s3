resource "aws_vpc" "network" {
  cidr_block = var.vpc-cidr
  tags = {
    Name = var.vpc-name
  }

}

resource "aws_subnet" "public-subnet" {
  vpc_id     = aws_vpc.network.id
  cidr_block = var.public-subnet-cidr
  tags = {
    Name = var.public-subnet-name
  }
}

resource "aws_subnet" "private-subnet" {
  vpc_id     = aws_vpc.network.id
  cidr_block = var.private-subnet-cidr
  tags = {
    Name = var.private-subnet-name
  }
}

resource "aws_internet_gateway" "terraform-igw" {
  vpc_id = aws_vpc.network.id
  tags = {
    Name = "terraform-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.network.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terraform-igw.id
  }
  tags = {
    Name = var.terraform-rtb
  }
}