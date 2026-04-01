
---

# **README.md — VPC With Public & Private Subnets (Terraform Module)**

## 🌐 **Overview**

This Terraform configuration provisions a complete AWS networking foundation, including:

- A **VPC**
- Multiple **public** and **private** subnets across Availability Zones
- An **Internet Gateway (IGW)** for outbound internet access
- A **public route table** associated only with public subnets
- Private subnets isolated from the internet
- Clean, modular structure using `modules/vpc`

The user only needs to modify the variables inside the module block shown below.  
All underlying logic—routing, associations, IGW creation—is handled inside the module.

---

## 📁 **Module Structure**

```
.
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── vpc/
        ├── main.tf
        ├── variables.tf
        ├── outputs.tf
```

---

## 🚀 **How It Works**

### **1. VPC Creation**
The module creates a VPC using the CIDR block and name provided in `vpc-config`.

### **2. Subnet Creation**
You can define **multiple public and private subnets** by passing a map of subnet objects.

Each subnet supports:

- `cidr_block`
- `az`
- `public` (true/false)
- `name`

### **3. Internet Gateway & Routing**
If a subnet is marked `public = true`, the module:

- Creates an Internet Gateway (IGW)
- Creates a public route table
- Adds a default route (`0.0.0.0/0`) to the IGW
- Associates all public subnets with the public route table

Private subnets remain isolated with no internet route.

---

## 🧩 **User‑Editable Configuration**

The only code the user needs to modify is this module block:

```hcl
module "vpc" {
  source = "./modules/vpc"

  vpc-config = {
    cidr_block = "10.0.0.0/16"
    name       = "vpc-main"
  }

  subnet-config = {
    public_subnet = {
      cidr_block = "10.0.1.0/24"
      az         = "us-east-1a"
      public     = true
      name       = "prod-public-subnet"
    }

    public_subnet-1 = {
      cidr_block = "10.0.3.0/24"
      az         = "us-east-1b"
      public     = true
      name       = "nonprod-public-subnet"
    }

    private_subnet = {
      cidr_block = "10.0.2.0/24"
      az         = "us-east-1a"
      name       = "prod-private-subnet"
    }

    private_subnet-1 = {
      cidr_block = "10.0.4.0/24"
      az         = "us-east-1b"
      name       = "nonprod-private-subnet"
    }
  }
}
```

### 🔧 **What You Can Change**
You may update:

- VPC CIDR block  
- Subnet CIDR blocks  
- Availability Zones  
- Subnet names  
- Whether a subnet is public or private  

### ❗ **Important Note**
Terraform variable names **cannot contain hyphens**.  
Inside the module, these keys will be normalized (e.g., `public_subnet_1`) to avoid errors.

---

## 📤 **Outputs**

The module typically exports:

- VPC ID  
- Public subnet IDs  
- Private subnet IDs  
- Internet Gateway ID  
- Route table IDs  

(Actual outputs depend on your module implementation.)

---

## ▶️ **How to Deploy**

```sh
terraform init
terraform plan
terraform apply
```

---

## 📝 **Summary**

This module provides a clean, reusable way to deploy:

- A VPC  
- Multiple public & private subnets  
- Internet Gateway  
- Public route table associations  

All complexity is abstracted away—**the user only edits the module input block**.

---

