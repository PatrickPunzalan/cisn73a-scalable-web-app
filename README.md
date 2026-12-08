# cisn73a-scalable-web-app
CISN 73A Final Project: Scalable Web App on EC2, Elastic Beanstalk, and CloudFormation

## Architecture

![Architecture Diagram](architecture-diagram.png)

## Repository Structure

`scripts/user-data.sh` — Part A EC2 Apache/PHP IMDSv2 bootstrap script.
`app/part-b-v1/index.php` — Part B Elastic Beanstalk application v1.
`app/part-b-v2/index.php` — Part B Elastic Beanstalk application v2.
`cloudformation/template.yaml` — Part C CloudFormation template (Launch Template, ASG, Target Tracking Policy, ALB).
`evidence/` — Part A verification and cleanup screenshots.

## Deployment Steps

### Part A: EC2, Auto Scaling Group & Application Load Balancer
Step 1: Create a Launch Template using `scripts/user-data.sh` to install Apache (`httpd`) and PHP and serve instance metadata via IMDSv2.
Step 2: Create an Application Load Balancer (ALB) and Target Group with HTTP health checks.
Step 3: Create an Auto Scaling Group (ASG) attached to the Target Group and configure a CloudWatch CPU alarm for scaling.
Step 4: Verify live ALB traffic, healthy targets, self-healing, and cleanup after testing.

### Part B: AWS Elastic Beanstalk
Step 1: Create an Elastic Beanstalk PHP environment and deploy `app/part-b-v1/index.php`.
Step 2: Deploy an updated application version using `app/part-b-v2/index.php`.
Step 3: Verify environment health (`Ok`), CloudFormation stack status, and the live v2 application.

### Part C: AWS CloudFormation (Infrastructure as Code)
Step 1: Deploy `cloudformation/template.yaml` via the AWS CloudFormation console or CLI.
Step 2: Wait for stack creation (`CREATE_COMPLETE`), which provisions `WebLaunchTemplate`, `WebAutoScalingGroup` (Min: 2, Max: 4, Desired: 2), `WebScalingPolicy` (50% CPU target tracking), `WebTargetGroup`, and `WebALB`.
Step 3: Open the `LoadBalancerURL` stack output to verify the live application.

## Evidence

Part A ALB Live App: [part-a-alb-live-app.png](evidence/part-a-alb-live-app.png)
Part A Healthy Targets: [part-a-healthy-targets.png](evidence/part-a-healthy-targets.png)
Part A ASG Self-Healing: [part-a-asg-self-healing.png](evidence/part-a-asg-self-healing.png)
Part A CloudWatch Alarm: [part-a-cloudwatch-alarm.png](evidence/part-a-cloudwatch-alarm.png)
Cleanup Empty EC2: [cleanup-empty-ec2.png](evidence/cleanup-empty-ec2.png)
Part B EB App Versions: [part-b-eb-app-versions.png](part-b-eb-app-versions.png)
Part B EB CloudFormation Stack: [part-b-eb-cfn-stack.png](part-b-eb-cfn-stack.png)
Part B EB Health OK: [part-b-eb-health-ok.png](part-b-eb-health-ok.png)
Part B EB Live App v2: [part-b-eb-live-app-v2.png](part-b-eb-live-app-v2.png)
Part C CFN Create Complete: [part-c-cfn-create-complete.png](part-c-cfn-create-complete.png)
Part C CFN Live App: [part-c-cfn-live-app.png](part-c-cfn-live-app.png)

## AI Use Note

AI assistance was used to help draft documentation, organize repository structure, and review CloudFormation and shell configuration scripts. All AWS deployments, testing, and verification screenshots were performed and validated by the author.