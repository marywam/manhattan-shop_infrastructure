# manhattan-shop_infrastructure

### Prometheus Screenshots
<img width="1905" height="971" alt="Screenshot From 2025-10-09 00-32-57" src="https://github.com/user-attachments/assets/b0b949ac-ccd0-4320-8e04-7a4ac0225595" />

### Grafana Screeenshots

## Image One
<img width="1905" height="1007" alt="Screenshot From 2025-10-09 00-42-42" src="https://github.com/user-attachments/assets/3a361376-8cb1-48c8-a769-ac3a0656dc63" />


## Image Two
<img width="1905" height="1007" alt="Screenshot From 2025-10-09 00-45-36" src="https://github.com/user-attachments/assets/660a489d-f745-49da-82ab-75049026838e" />

---

## 📘 Overview

This repository contains the complete **Infrastructure-as-Code (IaC)** setup for the **Manhattan Shop** deployment.  
It automates provisioning, deployment, and monitoring for both backend and frontend applications using:

- **Terraform** for AWS resource provisioning  
- **Docker Compose** for containerized deployment  
- **Prometheus + Grafana** for performance and resource monitoring  

---

## 🧩 Architecture Summary

**Components:**
- **AWS EC2 (Ubuntu 24.04)** — hosts application containers
- **PostgreSQL** — main database, running as a Docker service
- **Backend (Django)** — API layer handling business logic
- **Frontend (React)** — customer-facing web interface
- **Prometheus & Grafana** — monitoring and metrics visualization
- **cAdvisor & PostgreSQL Exporter** — container and DB metrics collection
- **S3 Bucket** — media storage (`manhattan-shop-media`)


---

## 🚀 Terraform Setup (IaC)

### Files Overview
| File | Description |
|------|--------------|
| `main.tf` | EC2 instance + security group definitions |
| `providers.tf` | AWS provider configuration |
| `variables.tf` | Configurable parameters (region, instance type, etc.) |
| `terraform.tfvars` | Custom variable values (region, key name, credentials) |
| `outputs.tf` | Outputs EC2 public IP after provisioning |

### Example Command Flow

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Review changes before apply
terraform plan

# Apply and provision resources
terraform apply -auto-approve

# Get EC2 public IP
terraform output ec2_public_ip

