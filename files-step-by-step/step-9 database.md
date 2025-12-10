Create RDS MySQL Database
✅ Before Starting (Checklist)
Component	Needed?	Status
VPC	vpc-3tier	Must exist
Subnets	private-db-a & private-db-b	Required
Route Table	rt-private-db (NO 0.0.0.0/0)	Required
Security Group	sg-db (MySQL 3306 allowed only from sg-app)	Required

If all exist → Proceed ✔️

1️⃣ Create DB Subnet Group

Go to RDS Console → Subnet groups

Click Create DB subnet group

Fill the values:

Field	Value
Name	db-subnet-group
VPC	vpc-3tier
Subnets	Select AZ-wise:
Subnet 1	private-db-a (ap-south-1a)
Subnet 2	private-db-b (ap-south-1b)

Click Create

This tells RDS where DB instances are allowed to run.

2️⃣ Create MySQL RDS Database

Go to:
RDS → Databases → Create database

2.1 Choose creation method

✔ Standard create

2.2 Engine options

Select: MySQL

Version: default or latest

2.3 Templates

Free tier → for testing

Production → for real workloads

2.4 Settings

DB instance identifier: mysql-db

Master username: admin

Password: create & save securely

2.5 Instance configuration

Free tier: db.t3.micro

2.6 Storage

Type: gp3 / gp2

Size: 20 GB

Disable autoscaling (optional for labs/testing)

3️⃣ Connectivity (Very Important)
Under Connectivity:
Setting	Value
VPC	vpc-3tier
DB Subnet Group	db-subnet-group
Public access	❌ No (DB must stay private)
VPC Security Group	✔ sg-db
Availability Zone	No preference
Port	3306
4️⃣ Additional Configuration

Scroll down:

Initial database name: appdb (optional)

Backup: enable or disable (your choice)

Monitoring: optional

Deletion protection: Disable (recommended for test environments)

5️⃣ Create Database

Click Create database

⏳ Wait 5–10 minutes → Status becomes Available

6️⃣ Copy the RDS Endpoint

After DB is ready:

Go to RDS → Databases

Click mysql-db

Copy the endpoint:

Example:

mysql-db.xxxxxx.ap-south-1.rds.amazonaws.com


Use this endpoint in your application or EC2 app servers.

7️⃣ Security Group Rules Summary
SG	Rule
sg-db	Inbound 3306 only from sg-app

This ensures only backend application servers can reach the DB.