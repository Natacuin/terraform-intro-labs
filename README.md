# Introduction To Terraform
A practical demonstration repository created for an introductory presentation on Terraform Infrastructure as Code (IaC). This project contains a series of incremental labs and complete sample configurations, guiding you from setting up your environment to provisioning your first infrastructure resources. It’s designed to be a clear, executable blueprint for understanding Terraform’s basic syntax and operational lifecycle.

![Terraform](https://img.shields.io/badge/terraform-2b9348?style=flat&logo=terraform&logoColor=white)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat)](./LICENSE)

# How to use it?
Install [Terraform CLI](https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli). For the last 2 labs an Azure and AWS account is needed.

Clone the repo, move to each lab folder, check the file(s) and run the commands:

`Terraform init` to initialize terraform on the folder.  
`Terraform plan` to know what changes will be done.  
`Terraform apply` to actually run the files.  
`Terraform destroy` to destroy the objects created with the previous commands.


## lab01 - How to create a text file in a local machine.

In this lab the only Terraform Configuration File available is local.tf, for the demo, you can change the parameters _filename_ and _content_ and then run the ```terraform init```, ```terraform plan```, and ```terraform apply``` commands to create the file in the local directory. Then you can change the _content_ again, run the ```terraform plan``` to show how terraform identifies that the file must be replaced.

## lab02 - How to create a text file in a local machine using variables.

In this lab there are 3 files, the main.tf very similar to the local.tf file in the lab01, and 2 more files: variables.tf that contains defitions of 2 or the 3 variables used in the main.tf file and variables.tfvars that includes the values for 2 of the 3 variables used in the main.tf file. For the demo after explain how variables work run the ```terraform init```, ```terraform plan -var-file variables.tfvars``` command, and optionally the ```terraform apply -var-file variables.tfvars``` command.

## lab03 - How to use more than one provider. One to create a local file, another to create a random password.

In this lab the main.tf file has 2 resources block, one for the random provider and one for the local provider. For demo porpuses you can run the ```terraform init```, ```terraform plan```, and ```terraform apply``` commands without any change, and then change the _content_ for something like: 

```content  ="Password: ${random_password.user_password.result} length: ${random_password.user_password.length}"```

## lab04 - How to use the ```Terraform console``` command fetching information from the variables file.

In this demo the main idea is to show how some of the terraform functions work, for that you need to use first the ```terraform console``` command, and the based on the information in the variables.tf file you can run this commands:

```lookup(var.regions_in_AWS,"USA")```
```title(lookup(var.regions_in_AWS,"USA"))```
```length(tolist(var.roles))```
```substr(lookup(var.regions_in_AWS,"USA"),3,2)```
```file("variables.tf")```

## lab05 - How to create resources on AWS.

In this demo the idea is to explain the teraform resources block in the file main.tf for AWS, and then run the ```terraform init```, ```terraform plan```, and ```terraform apply``` commands, show the resources created in AWS and finally run the ```terraform destroy``` command.

### Note 
You need to have the AWS CLI installed and configured, an AWS account and at least one access key.

How to [install](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) AWS CLI  
How to create an access key [tutorial](https://www.youtube.com/watch?v=Rp-A84oh4G8).

### Disclaimer
The code in this lab will create an AWS user a security group and a virtual machine. The user and security group are free of charge, but the virtual machine can be charged. Remove the following section to avoid any unplanned charges:


```Terraform
# Create an EC2 instance
resource "aws_instance" "myEC2Instance" {
  ami             = "ami-07dfed28fcf95241c" # Replace with your desired AMI ID
  instance_type   = "t2.micro"
  security_groups = [aws_security_group.mySecurityGroup.name]

  tags = {
    Name = "MyEC2Instance"
  }
}
```

## lab06 - How to create resources in Azure.

In this demo the idea is explain the teraform resources block in the file main.tf for AZURE, and then run the ```terraform init```, ```terraform plan```, and ```terraform apply``` commands, show the resources created in AWS and finally run the ```terraform destroy``` command.

### Note 
You need to have the Azure CLI installed and configured an Azure Account and a Service Principal.

How to [install Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli?view=azure-cli-latest).  
How to install Azure CLI video [tutorial](https://www.youtube.com/watch?v=tD-ixw8szIQ).  
There are several ways to interact with the Azure CLI, for demostration porpuses run the ```az login``` command to authenticate with Azure is fine, but it does not work if you try to implement this solution in a pipeline, there are several ways to solve this, for example [Authenticating using a Service Principal](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/guides/service_principal_client_secret)

Once you have the service principal and the secret, you need to save the data in environment variables using for example a PowerShell command:

```PowerShell
[System.Environment]::SetEnvironmentVariable("ARM_CLIENT_ID", "00000000-0000-0000-0000-000000000000", "User")
[System.Environment]::SetEnvironmentVariable("ARM_CLIENT_SECRET", "12345678-0000-0000-0000-000000000000", "User")
[System.Environment]::SetEnvironmentVariable("ARM_TENANT_ID", "10000000-0000-0000-0000-000000000000", "User")
[System.Environment]::SetEnvironmentVariable("ARM_SUBSCRIPTION_ID", "20000000-0000-0000-0000-000000000000", "User")
```
