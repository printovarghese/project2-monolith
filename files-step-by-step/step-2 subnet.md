Step 2 – Create Subnets (6 Total)
2.2 Subnets
Create Subnets

Go to:
VPC Console → Subnets → Create subnet

Create all 6 subnets under the VPC vpc-3tier.

1. public-web-a

VPC: vpc-3tier

AZ: ap-south-1a

CIDR: 10.0.1.0/24

2. public-web-b

VPC: vpc-3tier

AZ: ap-south-1b

CIDR: 10.0.2.0/24

3. private-app-a

VPC: vpc-3tier

AZ: ap-south-1a

CIDR: 10.0.11.0/24

4. private-app-b

VPC: vpc-3tier

AZ: ap-south-1b

CIDR: 10.0.12.0/24

5. private-db-a

VPC: vpc-3tier

AZ: ap-south-1a

CIDR: 10.0.21.0/24

6. private-db-b

VPC: vpc-3tier

AZ: ap-south-1b

CIDR: 10.0.22.0/24

Enable Public IP Assignment (for public-web-a and public-web-b)

After creation:

Go to Subnets

Select:

public-web-a

public-web-b

Actions → Edit subnet settings

Enable:
✔ Auto-assign public IPv4 address

Output After Step 2

You now have:

Subnet	CIDR	AZ	Public/Private
public-web-a	10.0.1.0/24	ap-south-1a	Public
public-web-b	10.0.2.0/24	ap-south-1b	Public
private-app-a	10.0.11.0/24	ap-south-1a	Private
private-app-b	10.0.12.0/24	ap-south-1b	Private
private-db-a	10.0.21.0/24	ap-south-1a	Private
private-db-b	10.0.22.0/24	ap-south-1b	Private