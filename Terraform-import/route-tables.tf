# rt-public
resource "aws_route_table" "rt-public" {
  vpc_id = aws_vpc.main.id

  # Public subnets → Internet through IGW
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw-3tier.id
  }

  tags = {
    Name = "rt-public"
  }
}

# Subnet associations for public route table
resource "aws_route_table_association" "public-web-a" {
  subnet_id      = aws_subnet.public-web-a.id
  route_table_id = aws_route_table.rt-public.id
}

resource "aws_route_table_association" "public-web-b" {
  subnet_id      = aws_subnet.public-web-b.id
  route_table_id = aws_route_table.rt-public.id
}

# rt-private-app-a
resource "aws_route_table" "rt-private-app-a" {
  vpc_id = aws_vpc.main.id

  # Private app subnet in ap-south-1a → NAT-A
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat-a.id
  }

  tags = {
    Name = "rt-private-app-a"
  }
}

# Subnet association for private-app-a
resource "aws_route_table_association" "private-app-a" {
  subnet_id      = aws_subnet.private-app-a.id
  route_table_id = aws_route_table.rt-private-app-a.id
}

# rt-private-app-b
resource "aws_route_table" "rt-private-app-b" {
  vpc_id = aws_vpc.main.id

  # Private app subnet in ap-south-1b → NAT-B
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat-b.id
  }

  tags = {
    Name = "rt-private-app-b"
  }
}

# Subnet association for private-app-b
resource "aws_route_table_association" "private-app-b" {
  subnet_id      = aws_subnet.private-app-b.id
  route_table_id = aws_route_table.rt-private-app-b.id
}

# rt-private-db
resource "aws_route_table" "rt-private-db" {
  vpc_id = aws_vpc.main.id

  # No 0.0.0.0/0 route here (DB should NOT have internet access)
  tags = {
    Name = "rt-private-db"
  }
}

# Subnet associations for private-db
resource "aws_route_table_association" "private-db-a" {
  subnet_id      = aws_subnet.private-db-a.id
  route_table_id = aws_route_table.rt-private-db.id
}

resource "aws_route_table_association" "private-db-b" {
  subnet_id      = aws_subnet.private-db-b.id
  route_table_id = aws_route_table.rt-private-db.id
}
