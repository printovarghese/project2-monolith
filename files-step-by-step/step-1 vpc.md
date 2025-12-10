Step 1 – Create VPC (vpc-3tier)
1. Plan Basics

Region: ap-south-1
Availability Zones:

ap-south-1a

ap-south-1b

VPC CIDR: 10.0.0.0/16

2. Create the VPC
2.1 VPC Creation (AWS Console)

Go to AWS Console → VPC → Your VPCs → Create VPC

Select VPC only

Enter:

Name: vpc-3tier

IPv4 CIDR: 10.0.0.0/16

Leave remaining settings as default

Click Create VPC

Tags (recommended)
Key	Value
Name	vpc-3tier
Env	prod / dev
Output After Step 1

You should now have:

VPC ID → something like vpc-0abcd1234xxxxxxx

CIDR block → 10.0.0.0/16

Default route table

Default NACL

Default security group