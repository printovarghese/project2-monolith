Create Security Groups (6 SGs)

Go to:
EC2 Console → Security Groups → Create security group
Make sure all SGs are created inside vpc-3tier.

4.1 sg-bastion
Purpose: SSH access for admin
Inbound Rules
Type	Port	Source	Notes
SSH	22	Your IP only (x.x.x.x/32)	Secure admin access
Outbound Rules

All traffic (default)

4.2 sg-zabbix
Purpose: Zabbix monitoring server
Inbound Rules
Type	Port	Source	Notes
HTTP	80	Bastion IP / Office IP	Optional
HTTPS	443	Bastion IP / Office IP	Optional
Zabbix Server	10051	sg-app / sg-db	Allow agents to communicate
SSH	22	sg-bastion	Admin access
Outbound Rules

All traffic

4.3 sg-alb
Purpose: Application Load Balancer
Inbound Rules
Type	Port	Source	Notes
HTTP	80	0.0.0.0/0	Public access
HTTPS (optional)	443	0.0.0.0/0	If SSL is used
Outbound Rules

All traffic
(ALB outbound rules will later target sg-web through target groups.)

4.4 sg-web (Frontend Web Servers)
Inbound Rules
Type	Port	Source	Notes
HTTP	80	sg-alb	Only ALB can access web servers
SSH	22	sg-bastion	Admin access
Zabbix Agent	10050	sg-zabbix	Monitoring
Outbound Rules

All traffic

4.5 sg-app (Backend Application Tier)
Inbound Rules
Type	Port	Source	Notes
App Port	9000	sg-web	Example: PHP-FPM / backend service
Zabbix Agent	10050	sg-zabbix	Monitoring
SSH	22	sg-bastion	Admin access
Outbound Rules

All traffic

4.6 sg-db (Database Tier)
Inbound Rules
Type	Port	Source	Notes
MySQL	3306	sg-app	Only backend can access DB
MySQL (optional)	3306	sg-bastion	Direct DB admin (optional)
Outbound Rules

All traffic