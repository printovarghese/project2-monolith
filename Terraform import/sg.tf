# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "sg-0e591dc9e6dd011e3"
resource "aws_security_group" "sg_zabbix" {
  description = "zabbix"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 10050
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 10050
    }, {
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
    }, {
    cidr_blocks      = []
    description      = ""
    from_port        = 22
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0b22689072f5f0fe8"]
    self             = false
    to_port          = 22
  }]
  name                   = "sg_zabbix"
  name_prefix            = null
  region                 = "ap-south-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "sg-zabbix"
  }
  tags_all = {
    Name = "sg-zabbix"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform from "sg-0fd2359357f2bf34b"
resource "aws_security_group" "sg_app" {
  description = "App"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = []
    description      = ""
    from_port        = 10050
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0e591dc9e6dd011e3"]
    self             = false
    to_port          = 10050
    }, {
    cidr_blocks      = []
    description      = ""
    from_port        = 22
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0b22689072f5f0fe8"]
    self             = false
    to_port          = 22
    }, {
    cidr_blocks      = []
    description      = ""
    from_port        = 9000
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-01c427fb4554caefc"]
    self             = false
    to_port          = 9000
  }]
  name                   = "sg_app"
  name_prefix            = null
  region                 = "ap-south-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "sg-app"
  }
  tags_all = {
    Name = "sg-app"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform from "sg-0b22689072f5f0fe8"
resource "aws_security_group" "sg_bastion" {
  description = "Bastion only"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 22
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 22
  }]
  name                   = "sg_bastion"
  name_prefix            = null
  region                 = "ap-south-1"
  revoke_rules_on_delete = null
  tags = {
    Name       = "sg_bastion"
    sg_bastion = "sg_bastion"
  }
  tags_all = {
    Name       = "sg_bastion"
    sg_bastion = "sg_bastion"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform from "sg-05785d1a5ea3f7867"
resource "aws_security_group" "sg_alb" {
  description = "ALB"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
    }, {
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 80
  }]
  name                   = "sg_+alb"
  name_prefix            = null
  region                 = "ap-south-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "sg-alb"
  }
  tags_all = {
    Name = "sg-alb"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform from "sg-01c427fb4554caefc"
resource "aws_security_group" "sg_web" {
  description = "Web"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = []
    description      = ""
    from_port        = 10050
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0e591dc9e6dd011e3"]
    self             = false
    to_port          = 10050
    }, {
    cidr_blocks      = []
    description      = ""
    from_port        = 22
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0b22689072f5f0fe8"]
    self             = false
    to_port          = 22
    }, {
    cidr_blocks      = []
    description      = ""
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-05785d1a5ea3f7867"]
    self             = false
    to_port          = 80
  }]
  name                   = "sg_web"
  name_prefix            = null
  region                 = "ap-south-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "sg-web"
  }
  tags_all = {
    Name = "sg-web"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}

# __generated__ by Terraform from "sg-034d58f6c47403be2"
resource "aws_security_group" "sg_db" {
  description = "DB"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = []
    description      = ""
    from_port        = 3306
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-01c427fb4554caefc", "sg-0b22689072f5f0fe8", "sg-0fd2359357f2bf34b"]
    self             = false
    to_port          = 3306
  }]
  name                   = "sg_db"
  name_prefix            = null
  region                 = "ap-south-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "sg-db"
  }
  tags_all = {
    Name = "sg-db"
  }
  vpc_id = "vpc-0bc0c0504858858ce"
}
