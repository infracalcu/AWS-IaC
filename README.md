# AWS Secure VPC IaC

This project demonstrates a secure AWS network architecture using public and private subnets.
The infrastructure is managed as code with Terraform.

## Architecture

![AWS Secure VPC Architecture](architecture.png)

The architecture includes:

- A VPC named `demo-vpc` with the CIDR block `172.16.0.0/16`
- A public subnet with the CIDR block `172.16.0.0/24`
- Three private subnets for internal EC2 instances
- An Internet Gateway for public subnet connectivity
- A bastion host for controlled SSH access
- Private EC2 instances in availability zones `us-east-1b`, `us-east-1c`, and `us-east-1x`
- SSH access to the bastion host through port `22`
- SSH forwarding from the bastion host to private EC2 instances

## Security Model

- Public resources are isolated in the public subnet.
- Application or workload instances run in private subnets.
- Administrative SSH access enters through the bastion host.
- Direct inbound access from the internet to private EC2 instances is not provided.

## Region

The architecture is deployed in the `us-east-1` AWS region.
