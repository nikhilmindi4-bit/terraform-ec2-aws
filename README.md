# Terraform EC2 Project (AWS)

This project shows how I created an AWS EC2 instance using Terraform.  
I built this project to understand Infrastructure as Code and to practice real-world cloud automation.

---

## What I did in this project
- Created an EC2 instance using Terraform
- Used AWS Free Tier (t2.micro)
- Configured SSH access using a key pair
- Managed the instance using Terraform lifecycle commands
- Structured the project in a clean and reusable way

---

## Tools Used
- Terraform
- AWS EC2
- AWS CLI
- SSH / PuTTY (Windows)

---

## Project Files
terraform-ec2-aws/
├── main.tf
├── variables.tf
├── outputs.tf
├── README.md
├── .gitignore

---
## How to run this project

### 1. Configure AWS credentials
aws configure

### 2. Initialize Terraform
terraform init

### 3. Check what will be created
terraform plan

### 4. Create the EC2 instance
terraform apply

### 5. (Optional) Remove the EC2 instance
terraform destroy

---

## Connecting to the server

### On Linux / Mac
ssh -i terraform-key.pem ec2-user@<PUBLIC_IP>

### On Windows
Use PuTTY after converting the `.pem` file to `.ppk` using PuTTYgen.

