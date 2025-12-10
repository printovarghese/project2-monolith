Internet Gateway, NAT Gateways & Route Tables
3.1 Create Internet Gateway

Go to VPC Console → Internet Gateways → Create internet gateway

Enter:

Name: igw-3tier

Click Create

After creation → Actions → Attach to VPC

Select vpc-3tier

3.2 Create NAT Gateways (Highly Available – 1 per AZ)

You will create two NAT Gateways, one in each public subnet.

Go to:
VPC Console → NAT Gateways → Create NAT gateway

NAT Gateway 1: nat-a

Name: nat-a

Subnet: public-web-a (ap-south-1a)

Elastic IP: Click Allocate new Elastic IP

Create NAT gateway

NAT Gateway 2: nat-b

Name: nat-b

Subnet: public-web-b (ap-south-1b)

Elastic IP: Click Allocate new Elastic IP

Create NAT gateway

Notes

NAT must be in public subnets

Private subnets will route outbound traffic → NAT → Internet Gateway