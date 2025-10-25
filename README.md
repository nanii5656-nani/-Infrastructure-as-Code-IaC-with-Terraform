# Terraform Docker IaC 

## Overview
This project uses **Terraform** to automate Docker container deployment.

Terraform pulls the latest **nginx** image and starts a container that maps port `8080` on the host to port `80` in the container.

---

## Steps I followed
1. Created Terraform configuration (`main.tf`).
2. Ran:
   ```bash
   terraform init
   terraform plan -out plan.out
   terraform apply "plan.out"
