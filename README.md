# 🚀 Terraform Infrastructure as Code (IaC) on AWS

This project demonstrates a complete Infrastructure as Code (IaC) implementation using Terraform to provision and configure AWS resources in an automated and repeatable manner.

<p align="center">
<img src="architecture.png" width="1000">
</p>


---

## 🧩 Architecture Overview

The architecture automates the full lifecycle of infrastructure provisioning and server configuration using Terraform with a remote backend.

### 🔧 Key Components:
- **Terraform CLI** – Infrastructure provisioning workflow
- **S3 Backend** – Remote state management
- **EC2 Instance** – Compute resource
- **Security Groups** – Network access control
- **Key Pair** – Secure SSH access
- **Provisioning Script** – Automated server setup
- **Outputs** – Public & Private IP exposure

---

## ⚙️ Workflow

```text
Terraform Init → Plan → Apply
        ↓
Infrastructure Provisioned on AWS
        ↓
EC2 Instance Launched
        ↓
Server Configured Automatically
        ↓
Application Ready to Use
