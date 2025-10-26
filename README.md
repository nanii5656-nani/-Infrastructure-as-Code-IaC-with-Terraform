# Terraform Docker IaC 

## Overview
This project uses **Terraform** to automate Docker container deployment.

Terraform pulls the latest **nginx** image and starts a container that maps port `8080` on the host to port `80` in the container.

---

## Steps I followed
1. Created Terraform configuration (`main.tf`).
2. Run:
   ```bash
   terraform init
   terraform plan -out plan.out
   terraform apply "plan.out"

## Verified container running:

   * docker ps

*Opened http:// localhost:8080 to confirm nginx running*

## Destroyed infrastructure using:

* terraform destroy -auto-approve

## Push everything to GitHub: 

* git init
* git add .
* git commit -m "Terraform Docker IaC Task - nginx container"
* git branch -M main
* git remote add origin https://github.com  /<your-username>/terraform-docker-task.git
* git push -u origin main

## Screeshots ( proof of work) :

<img width="1918" height="1015" alt="Screenshot 2025-10-25 120721" src="https://github.com/user-attachments/assets/0409d36d-8fbb-4656-937f-d8f2732043f6" />



<img width="1894" height="975" alt="Screenshot 2025-10-25 121303" src="https://github.com/user-attachments/assets/3c62979a-6b81-4d8b-b14c-a0ebcb5e23b8" />
