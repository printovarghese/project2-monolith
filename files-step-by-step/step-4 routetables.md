Step 4 – Route Tables Configuration

You will create 4 Route Tables:

Public RT – for both public-web subnets

Private-App-RT-a – for private-app-a

Private-App-RT-b – for private-app-b

Private-DB-RT – for both DB subnets (DB has no internet access)

3.3.1 Public Route Table
Create Route Table

Go to VPC Console → Route Tables → Create route table

Enter:

Name: rt-public

VPC: vpc-3tier

Click Create

Edit Routes

Default route exists:

10.0.0.0/16 → local

Add:

0.0.0.0/0 → igw-3tier

Subnet Associations

Associate:

public-web-a

public-web-b

3.3.2 Private-App-RT-a
Create Route Table

Name: rt-private-app-a

Routes

10.0.0.0/16 → local

0.0.0.0/0 → nat-a

Associate Subnet

private-app-a

3.3.3 Private-App-RT-b
Create Route Table

Name: rt-private-app-b

Routes

10.0.0.0/16 → local

0.0.0.0/0 → nat-b

Associate Subnet

private-app-b

3.3.4 Private-DB-RT
Create Route Table

Name: rt-private-db

Routes

10.0.0.0/16 → local

❌ Do NOT add 0.0.0.0/0 (DB must not have internet access)

Associate Subnets

private-db-a

private-db-b