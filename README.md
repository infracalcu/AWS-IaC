# AWS VPC Infrastructure as Code

A Terraform demo that creates an AWS VPC with one public subnet, one private subnet, and two EC2 instances. This is a learning example, not a production-ready secure VPC.

## What Terraform creates

The configuration in `networking.tf`, `computer.tf`, and `providers.tf` defines:

- One VPC with CIDR `172.16.0.0/16`
- One public subnet (`172.16.0.0/24`) in `us-east-1a`
- One private subnet (`172.16.1.0/24`) in `us-east-1b`
- An Internet Gateway and a default internet route for the public subnet
- Separate route tables for the public and private subnets
- One public EC2 instance with a public IP
- One private EC2 instance without a public IP
- Security groups for both instances

Both instances use the AMI ID `ami-03bb220679d2049ac` and instance type `t2.micro`. AMI IDs are region-specific, so verify that this AMI is available in the AWS region you use.

> The repository's `architecture.png` depicts a bastion host and three private subnets. Those resources are not created by the current Terraform configuration, so the image does not represent the deployed infrastructure.

## Network and security notes

- The public subnet has a route to the Internet Gateway. The public EC2 instance is assigned a public IP.
- The private subnet has no route to the Internet Gateway or a NAT gateway. The private instance therefore has no configured internet route.
- The public instance's security group allows inbound SSH (TCP port 22) from `0.0.0.0/0`. This exposes SSH to the internet; restrict it to a trusted IP range before applying this configuration.
- The private instance's security group allows inbound SSH from the entire public subnet CIDR (`172.16.0.0/24`). This is not a bastion-host setup.
- No EC2 key pair is configured by Terraform. The configuration does not provision SSH login credentials.
- The public security group's description mentions HTTP, but the configuration does not define an HTTP ingress rule.
- Both security groups allow all outbound traffic.

Do not use this configuration as-is for production or expose it to untrusted networks.

## Requirements

- Terraform CLI
- AWS CLI (used below to verify credentials)
- AWS credentials with permission to manage VPCs, subnets, route tables, Internet Gateways, EC2 instances, and security groups

The AWS provider constraint is `>= 6.75.0`. `terraform init` installs the provider and uses the dependency lock file.

The provider configuration declares the `us-east-1` region on an aliased provider, but the resources do not select that alias. Set `AWS_REGION` to ensure Terraform's default AWS provider uses the intended region.

## Deploy

Run these commands in PowerShell from the directory containing the `.tf` files. Configure AWS credentials first, for example with `aws configure`, or use an AWS profile.

```powershell
$env:AWS_REGION = "us-east-1"
# Optional: select a named AWS CLI profile
# $env:AWS_PROFILE = "my-profile"

aws sts get-caller-identity
terraform init
terraform fmt -check
terraform validate
terraform plan -out=tfplan
```

Review the plan, then apply it:

```powershell
terraform apply tfplan
```

Terraform stores state locally in `terraform.tfstate`. Keep state files and saved plan files private; they can contain sensitive infrastructure details. The repository's `.gitignore` excludes these files.

## Destroy

To destroy the resources managed by this Terraform state:

```powershell
terraform destroy
```

Review the proposed deletions before confirming. This permanently removes the managed infrastructure.

## Support

If this project helped you, [buy me a coffee](https://www.buymeacoffee.com/lynasovanna) ☕
