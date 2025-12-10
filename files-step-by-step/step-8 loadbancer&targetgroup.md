8 – Create Application Load Balancer (alb-web) & Target Group (tg-web)
8.1 Create Application Load Balancer

Go to EC2 Console → Load Balancers → Create Load Balancer

Select Application Load Balancer

Name: alb-web

Scheme: Internet-facing

VPC: vpc-3tier

8.2 Mappings (Subnets)

Select the two public subnets:

public-web-a

public-web-b

8.3 Security Group

Choose:

sg-alb

8.4 Create Target Group (tg-web)

If not already created, do this during ALB creation:

Name: tg-web

Target type: Instances      /add istance as pending below then only can add

Protocol: HTTP

Port: 80

VPC: vpc-3tier

Health Check Settings

Protocol: HTTP

Path: /

Click Create target group

8.5 Configure ALB Listener

Listener rule:

HTTP : 80 → Forward to tg-web

Click Create Load Balancer

Step 8.6 – Verify Target Group Configuration

If target group was created earlier:

Go to EC2 → Target Groups

Select tg-web

Verify:

Target type: Instances

Protocol: HTTP

Port: 80

VPC: vpc-3tier

Add Instances

Go to Targets tab

Click Register targets

Select:

The 2 instances launched by asg-web

Status initially: unhealthy

After a few seconds:

Status becomes healthy
(Apache is running & port 80 is open from sg-web → sg-alb)

Step 8.7 – Test the ALB

Go to EC2 → Load Balancers

Select alb-web

Copy the DNS name, example:

alb-web-123456.ap-south-1.elb.amazonaws.com

Test in browser:
http://alb-web-xxxxxxx.ap-south-1.elb.amazonaws.com

Expected:

Page shows: Web server ip-xx-xx-xx-xx

Refresh to confirm load balancing between 2 instances.