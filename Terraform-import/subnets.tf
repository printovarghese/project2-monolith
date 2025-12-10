# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_subnet" "public-web-a" {
  assign_ipv6_address_on_creation = false
  availability_zone               = "ap-south-1a"
  #  availability_zone_id                           = "aps1-az1"
  cidr_block = "10.0.1.0/24"
  #  customer_owned_ipv4_pool                       = null
  enable_dns64 = false
  #  enable_lni_at_device_index                     = 0
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv6_cidr_block                                = null
  ipv6_native                                    = false
  #  map_customer_owned_ip_on_launch                = false
  map_public_ip_on_launch = true
  #  outpost_arn                                    = null
  private_dns_hostname_type_on_launch = "ip-name"
  region                              = "ap-south-1"
  tags = {
    Name = "public-web-a"
  }
  tags_all = {
    Name = "public-web-a"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform
resource "aws_subnet" "private-app-b" {
  assign_ipv6_address_on_creation = false
  availability_zone               = "ap-south-1b"
  #  availability_zone_id                           = "aps1-az3"
  cidr_block = "10.0.12.0/24"
  #  customer_owned_ipv4_pool                       = null
  enable_dns64 = false
  #  enable_lni_at_device_index                     = 0
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv6_cidr_block                                = null
  ipv6_native                                    = false
  #  map_customer_owned_ip_on_launch                = false
  map_public_ip_on_launch = false
  #  outpost_arn                                    = null
  private_dns_hostname_type_on_launch = "ip-name"
  region                              = "ap-south-1"
  tags = {
    Name = "private-app-b"
  }
  tags_all = {
    Name = "private-app-b"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform
resource "aws_subnet" "public-web-b" {
  assign_ipv6_address_on_creation = false
  availability_zone               = "ap-south-1b"
  #  availability_zone_id                           = "aps1-az3"
  cidr_block = "10.0.2.0/24"
  #  customer_owned_ipv4_pool                       = null
  enable_dns64 = false
  #  enable_lni_at_device_index                     = 0
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv6_cidr_block                                = null
  ipv6_native                                    = false
  #  map_customer_owned_ip_on_launch                = false
  map_public_ip_on_launch = true
  #  outpost_arn                                    = null
  private_dns_hostname_type_on_launch = "ip-name"
  region                              = "ap-south-1"
  tags = {
    Name = "public-web-b"
  }
  tags_all = {
    Name = "public-web-b"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform
resource "aws_subnet" "private-db-a" {
  assign_ipv6_address_on_creation = false
  availability_zone               = "ap-south-1a"
  #  availability_zone_id                           = "aps1-az1"
  cidr_block = "10.0.21.0/24"
  #  customer_owned_ipv4_pool                       = null
  enable_dns64 = false
  #  enable_lni_at_device_index                     = 0
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv6_cidr_block                                = null
  ipv6_native                                    = false
  #  map_customer_owned_ip_on_launch                = false
  map_public_ip_on_launch = false
  #  outpost_arn                                    = null
  private_dns_hostname_type_on_launch = "ip-name"
  region                              = "ap-south-1"
  tags = {
    Name = "Private-db-a"
  }
  tags_all = {
    Name = "Private-db-a"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform
resource "aws_subnet" "private-db-b" {
  assign_ipv6_address_on_creation = false
  availability_zone               = "ap-south-1b"
  #  availability_zone_id                           = "aps1-az3"
  cidr_block = "10.0.22.0/24"
  #  customer_owned_ipv4_pool                       = null
  enable_dns64 = false
  #  enable_lni_at_device_index                     = 0
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv6_cidr_block                                = null
  ipv6_native                                    = false
  #  map_customer_owned_ip_on_launch                = false
  map_public_ip_on_launch = false
  #  outpost_arn                                    = null
  private_dns_hostname_type_on_launch = "ip-name"
  region                              = "ap-south-1"
  tags = {
    Name = "private-db-b"
  }
  tags_all = {
    Name = "private-db-b"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform
resource "aws_subnet" "private-app-a" {
  assign_ipv6_address_on_creation = false
  availability_zone               = "ap-south-1a"
  #  availability_zone_id                           = "aps1-az1"
  cidr_block = "10.0.11.0/24"
  #  customer_owned_ipv4_pool                       = null
  enable_dns64 = false
  #  enable_lni_at_device_index                     = 0
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv6_cidr_block                                = null
  ipv6_native                                    = false
  #  map_customer_owned_ip_on_launch                = false
  map_public_ip_on_launch = false
  #  outpost_arn                                    = null
  private_dns_hostname_type_on_launch = "ip-name"
  region                              = "ap-south-1"
  tags = {
    Name = "private-app-a"
  }
  tags_all = {
    Name = "private-app-a"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}
