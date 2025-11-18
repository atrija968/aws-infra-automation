AWS Infrastructure Automation with Terraform & Ansible

This project demonstrates a complete Infrastructure-as-Code (IaC) workflow for provisioning and configuring AWS resources using Terraform modules and Ansible roles.
It deploys a production-style setup using:

VPC

Subnets

Security Groups

IAM Role + Instance Profile

Auto Scaling Group (ASG)

Launch Template

Application Load Balancer (ALB)

EC2 instances running Amazon Linux 2023

Automated configuration using Ansible (Nginx, system updates, basic hardening)

This project is designed for mid-level DevOps/Cloud engineers and is fully compatible with AWS free tier (with ASG min/max adjusted).

Project Goals

Build AWS infrastructure automatically using Terraform.

Configure EC2 instances using Ansible over SSH via dynamic AWS inventory.

Demonstrate modular Terraform code suitable for production.

Follow recommended folder structure for both Terraform & Ansible.

Use AWS free-tier eligible resources to keep testing cost near zero.

Run everything inside WSL for consistent Linux-based behavior.

Architecture Overview
Terraform creates:

1 VPC (CIDR 10.0.0.0/16)

2 Public Subnets (ap-south-1a, ap-south-1b)

Internet Gateway + Route Table

ALB (Application Load Balancer)

Target Group + Listener (port 80)

IAM Role for EC2 → AmazonSSMManagedInstanceCore

Launch Template for Amazon Linux 2023

Auto Scaling Group (ASG)

Security Groups:

ALB SG (allow 80 from internet)

EC2 SG (allow 80 from ALB, 22 from your IP)

Ansible configures:

Installs Nginx

Deploys custom index.html using template

Updates system packages

Ensures nginx service is enabled and started

Uses AWS Dynamic Inventory to auto-detect EC2 instances

Traffic flow:
User → ALB → Target Group → ASG → EC2 → Nginx

Prerequisites
Local machine (Windows + WSL2)

Install inside WSL (Ubuntu):

Terraform (Linux binary)

AWS CLI

Python3 + venv

Ansible

boto3 & botocore (inside virtual env)

Install inside Windows:

Git

VSCode (optional)

Setup Instructions
1. Clone the repository
git clone https://github.com/<your-username>/aws-infra-automation.git
cd aws-infra-automation

2. Configure AWS CLI inside WSL
aws configure


Set:

AWS Access Key ID: <your-key>
AWS Secret Access Key: <your-secret>
Region: ap-south-1
Output: json


Verify:

aws sts get-caller-identity

3. Create SSH key inside WSL
mkdir -p ~/.ssh
ssh-keygen -t rsa -b 4096 -f ~/.ssh/aws-infra-key -C "aws-infra"


View public key:

cat ~/.ssh/aws-infra-key.pub

4. Import public key into AWS

Go to:

AWS Console → EC2 → Key Pairs → Import Key Pair
Name: aws-infra-key
Paste public key

Make sure region is ap-south-1.

5. Terraform Deployment (WSL)
cd /mnt/e/aws-infra-automation/terraform

terraform init
terraform validate
terraform plan
terraform apply


The output will show:

alb_dns_name = "http://<alb-endpoint>"

6. Configure EC2 using Ansible

Activate virtual environment (if created):

source ~/.venvs/ansible-env/bin/activate


Check dynamic inventory:

cd /mnt/e/aws-infra-automation/ansible
ansible-inventory --graph


Test connectivity:

ansible role_web -m ping


Apply configuration:

ansible-playbook site.yml

7. Test application

Open browser:

http://<alb_dns_name>


You should see the custom Nginx HTML page deployed by Ansible.

8. Clean Up (avoid AWS charges)
cd /mnt/e/aws-infra-automation/terraform
terraform destroy