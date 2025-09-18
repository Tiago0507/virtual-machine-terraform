# Modularized Virtual Machine Laboratory with Terraform

**Student:** Santiago Valencia García - A00395902

**Professor:** Christian David Flor Astudillo

**Date:** September 17, 2025

**Course:** Software Engineering V

Barberi School of Engineering, Design, and Applied Sciences

Universidad Icesi. Cali, Valle del Cauca, Colombia

---

## Introduction

This document outlines the process of provisioning an Azure Virtual Machine using a modularized Terraform structure. By separating the infrastructure into logical units (modules for networking and the virtual machine), the code becomes more reusable, organized, and scalable. This lab demonstrates the best practices of using Terraform modules to manage cloud infrastructure efficiently.

---

## 1. Project Structure and Initialization

The project is organized into a modular structure. The root directory contains the main configuration, while separate `modules` for `networking` and `vm` encapsulate their respective resources. This approach promotes separation of concerns and code reuse.

![image.png](screenshots/image.png)

The first step is to initialize the Terraform environment. The `terraform init` command downloads the necessary provider plugins and initializes the configured modules.

![image.png](screenshots/image%201.png)

---

## 2. Infrastructure Planning

Before deployment, the `terraform plan` command is executed. This generates an execution plan that details all the resources that will be created across the different modules. This step is critical for reviewing and validating the changes. The plan shows the creation of the resource group, networking components (VNet, Subnet), and the virtual machine with its associated resources (NIC, Public IP, NSG).

![image.png](screenshots/image%202.png)

![image.png](screenshots/image%203.png)

![image.png](screenshots/image%204.png)

![image.png](screenshots/image%205.png)

![image.png](screenshots/image%206.png)

![image.png](screenshots/image%207.png)

---

## 3. Resource Provisioning

The `terraform apply` command executes the previously generated plan, provisioning all the defined resources in Azure. The output confirms the successful creation of each component, concluding with the public IP address of the new virtual machine.

![image.png](screenshots/image%208.png)

![image.png](screenshots/image%209.png)

![image.png](screenshots/image%2010.png)

![image.png](screenshots/image%2011.png)

![image.png](screenshots/image%2012.png)

---

## 4. Connection and Verification
```
Credentials
User: terraformuser
Password: TerraformVM@57
IP: 52.168.25.198
```

To confirm that the virtual machine is operational and accessible, an SSH connection is established using the outputted public IP address and the defined credentials. The successful login confirms that the infrastructure, including the network security group rule allowing SSH traffic, is configured correctly.

![image.png](screenshots/image%2013.png)

![image.png](screenshots/image%2014.png)

The created resources are then verified in the Microsoft Azure portal. The `mi-grupo-recursos-modular` resource group contains all the components provisioned by Terraform, confirming that the state file matches the deployed infrastructure.

![image.png](screenshots/image%2015.png)

![image.png](screenshots/image%2016.png)

---

## 5. Resource Destruction

Finally, to ensure proper cleanup and avoid unnecessary costs, all created resources are destroyed.

The `terraform destroy` command reads the state file and removes all managed resources in the correct dependency order. The output shows the successful destruction of all components, leaving the Azure subscription in its initial state.

![image.png](screenshots/image%2017.png)

![image.png](screenshots/image%2018.png)

---

## Conclusion

This lab successfully demonstrates the power and efficiency of using a modular structure in Terraform. By breaking down the infrastructure into reusable `networking` and `vm` modules, the configuration becomes cleaner, easier to manage, and scalable for more complex projects. The entire lifecycle of the infrastructure, from planning and creation to connection and destruction, was handled seamlessly through Terraform commands.