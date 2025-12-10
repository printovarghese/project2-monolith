Create Auto Scaling Group (asg-web)
7.1 Start ASG Creation

Go to EC2 Console → Auto Scaling groups → Create Auto Scaling group

Auto Scaling group name: asg-web

7.2 Choose Launch Template

Select Launch template: lt-web

Version: Default or 1

Click Next

7.3 Select Network
VPC

Choose vpc-3tier

Subnets (Private Application Subnets)

Select:

private-app-a

private-app-b

(Instances will run in private subnets across 2 AZs.)

Click Next

7.4 Load Balancing (Skip for Now)

Click Next

7.5 Configure Group Size

Desired capacity: 2

Minimum capacity: 2

Maximum capacity: 4

7.6 Scaling Policies

For now choose:

None

(Optional)

Add Target Tracking → Average CPU = 60%

Click Next

7.7 Notifications (Optional)

Click Next

7.8 Add Tags

Optional but recommended:

Key	Value	Notes
Name	web-asg-instance	✔ Enable “Tag instances at launch”

Click Create Auto Scaling group

✔ ASG Created Successfully

asg-web is created and will automatically launch 2 instances in private subnets:

private-app-a

private-app-b

Verify Instances & Health
Check EC2 Instances

Go to EC2 → Instances

You should see 2 EC2 instances:

They must show:

Subnets:

private-app-a

private-app-b

No public IP (correct)

Security group: sg-web,sg-app

Check Instance Status Checks → Both should be Running and Healthy.