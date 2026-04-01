Problem Statement 

As a Cloud/Data Engineer, your task is to design and implement an Infrastructure as Code 
(IaC) solution using Terraform to automate the provisioning and management of Snowflake 
resources in a consistent, scalable, and secure manner. 
Project Objective 
Build a Terraform-based solution that: 
• Automates creation and management of Snowflake resources  
• Implements role-based access control (RBAC)  
• Ensures modular, reusable, and scalable Terraform code  
• Supports environment-based deployments (Dev, QA, Prod) 


Solution 

Terraform environment specific (dev,uat,prod) reusable modules created for resource provisioning.

Module 1: Warehouse 
Purpose: To create warehouses

Module 2: Database 
Purpose: To create database

Module 3 : Schema
Purpose: To create schema

Module 4 : Role
Purpose: To create roles

Module 5 : Grants
Purpose: To create grants


Terraform Commands used:
1.terraform init -upgrade
3.terraform validate
4.terraform workspace select dev
5.terraform plan
6.terraform apply 