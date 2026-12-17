# Lab 3 – Infrastructure as Code using Terraform

## Question 1
Explain declarative infrastructure provisioning and the
roles of providers and state files.

Terraform enables declarative infrastructure provisioning
by allowing users to define the desired infrastructure
using HashiCorp Configuration Language (HCL).

Providers act as interfaces between Terraform and external
platforms. In this project, the Docker provider manages
containers, networks and volumes.

The Terraform state file maintains mappings between
configuration resources and actual infrastructure.
It helps Terraform detect changes and achieve idempotency.

## Question 2
Explain the four core Terraform lifecycle stages.

1. Init – Initializes the working directory and downloads
   required providers.
2. Plan – Compares the desired configuration with existing
   infrastructure and previews proposed changes.
3. Apply – Executes the approved changes to create or
   modify infrastructure.
4. Destroy – Removes infrastructure managed by Terraform.

## Practical Observation

Six resources were provisioned successfully.
The frontend environment label was changed from development
to staging. Terraform recreated the affected container.
The subsequent plan returned exit code 0, confirming
idempotency. All six verification tests passed before teardown.
