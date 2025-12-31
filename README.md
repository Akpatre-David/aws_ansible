# Ansible Nginx Setup on AWS EC2

This project uses **Terraform** to create AWS EC2 instances and **Ansible** to:
- Update the system packages
- Install and start **Nginx**

The setup was tested on **Ubuntu EC2 instances** in AWS.

---

## Prerequisites

Before running Ansible, make sure you have:

- AWS EC2 instances already created (via Terraform)
- Public IP addresses of the EC2 instances
- SSH access using a private key
- Ansible installed on your local machine

Check Ansible version:
```bash
ansible --version
