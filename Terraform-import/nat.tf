# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_nat_gateway" "nat-a" {
  allocation_id            = "eipalloc-0a0c4d793a3d9fd04"
  availability_mode        = "zonal"
  connectivity_type        = "public"
  private_ip               = "10.0.1.40"
  region                   = "ap-south-1"
  secondary_allocation_ids = []
  #  secondary_private_ip_address_count = 0
  #  secondary_private_ip_addresses     = []
  subnet_id = "subnet-02b12f8e8207d17e0"
  tags = {
    Name = "nat-a"
  }
  tags_all = {
    Name = "nat-a"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform
resource "aws_nat_gateway" "nat-b" {
  allocation_id            = "eipalloc-0205158753408a96a"
  availability_mode        = "zonal"
  connectivity_type        = "public"
  private_ip               = "10.0.2.156"
  region                   = "ap-south-1"
  secondary_allocation_ids = []
  #  secondary_private_ip_address_count = 0
  #  secondary_private_ip_addresses     = []
  subnet_id = "subnet-0604fc3137d2eb710"
  tags = {
    Name = "nat-b"
  }
  tags_all = {
    Name = "nat-b"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}
