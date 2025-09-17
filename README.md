# Lab: Creating a Virtual Machine in Azure with Terraform

**Student:** Santiago Valencia García - A00395902  
**Professor:** Christian David Flor Astudillo  
**Date:** September 15, 2025  
**Course:** Software Engineering V  
Barberi School of Engineering, Design, and Applied Sciences  
Universidad Icesi. Cali, Valle del Cauca, Colombia

---

## Introduction

This document describes the process of provisioning a virtual machine in Microsoft Azure using Terraform as an Infrastructure as Code (IaC) tool. The objective is to define, create, and manage all necessary network and compute resources in an automated manner, demonstrating a reproducible and efficient workflow.

---

## 1. Authentication with Azure

The first step consists of authenticating with the Azure subscription through the Azure CLI. This process links the local work environment with the Azure account, allowing Terraform to manage resources remotely.

![image.png](screenshots/image.png)

---

## 2. Infrastructure Definition

The entire infrastructure is defined in a configuration file named `main.tf`. This file declares all the resources that will be deployed.

![image.png](screenshots/image%201.png)

![image.png](screenshots/image%202.png)

![image.png](screenshots/image%203.png)

The main resources defined in the code are:

* **Resource Group (`azurerm_resource_group`):** A logical container for all project resources.
* **Virtual Network and Subnet (`azurerm_virtual_network`, `azurerm_subnet`):** Create an isolated network environment.
* **Public IP and Network Interface (`azurerm_public_ip`, `azurerm_network_interface`):** Allow the VM to be accessible from the internet.
* **Virtual Machine (`azurerm_linux_virtual_machine`):** Defines the compute specifications, operating system image, and access credentials.
* **Output (`output`):** Exposes the public IP address upon completion to facilitate the connection.

---

## 3. Initialization and Planning

Before applying the changes, the actions to be performed are prepared and reviewed.

First, `terraform init` is executed to initialize the working directory, downloading the necessary Azure provider.

![image.png](screenshots/image%204.png)

Next, `terraform plan` generates an execution plan that details the actions to be performed. This step is crucial for reviewing and validating the changes, ensuring that the expected resources will be created.

![image.png](screenshots/image%205.png)

![image.png](screenshots/image%206.png)

![image.png](screenshots/image%207.png)

![image.png](screenshots/image%208.png)

---

## 4. Provisioning and Verification

With the plan validated, the infrastructure creation proceeds.

![image.png](screenshots/image%209.png)

The `terraform apply` command executes the plan, provisioning all resources in Azure. Upon completion, the public IP address of the virtual machine is displayed.

![image.png](screenshots/image%2010.png)

![image.png](screenshots/image%2011.png)

Afterward, the successful creation of the resources is verified directly in the Microsoft Azure portal, where all components are visible within the `mi-grupo-recursos-terraform` resource group.

![image.png](screenshots/image%2012.png)

![image.png](screenshots/image%2013.png)

![image.png](screenshots/image%2014.png)

---

## 5. Connection and Operation

A connection is made to the virtual machine via SSH to confirm its accessibility and functionality.

The connection is successfully established using the defined credentials, which confirms that the machine is operational and correctly configured.

```
Credentials
User: terraformuser
Password: TerraformVM@57
IP: 172.190.167.135
```

![image.png](screenshots/image%2015.png)

![image.png](screenshots/image%2016.png)

---

## 6. Resource Destruction

For efficient cost management and to ensure a complete cleanup of the environment, all created resources are deleted.

![image.png](screenshots/image%2017.png)

The `terraform destroy` command reverts the actions of `apply`, deleting all managed resources and leaving the Azure subscription in its original state.

---

## Conclusion

The use of Terraform allowed for the successful provisioning and management of a virtual machine in Azure, along with all its associated network components. The process proved to be declarative, predictable, and automated, validating the effectiveness of Infrastructure as Code for creating cloud environments in a consistent and controlled manner.