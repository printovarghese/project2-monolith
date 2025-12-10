# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "igw-04d030a18b2465221"
resource "aws_internet_gateway" "igw-3tier" {
  region = "ap-south-1"
  tags = {
    Name = "igw-3tier"
  }
  tags_all = {
    Name = "igw-3tier"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}
