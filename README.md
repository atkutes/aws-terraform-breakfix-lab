# AWS Terraform Break-Fix Lab

## Overview

A hands-on AWS infrastructure, troubleshooting, and cloud security project built using Terraform.

The project simulates operational and security incidents across application, networking, routing, and identity layers.

The primary objective is to develop practical cloud troubleshooting skills through systematic investigation, root cause analysis, secure remediation, and validation.

## Architecture
```mermaid
flowchart TB
    User[Cloud Engineer]
    SSO[AWS IAM Identity Center]
    SSM[AWS Systems Manager]
    IAM[IAM Role - Least Privilege]

    subgraph AWS["AWS Cloud - eu-north-1"]
        IGW[Internet Gateway]

        subgraph VPC["VPC - 10.0.0.0/16"]
            RT[Public Route Table]

            subgraph Subnet["Public Subnet - 10.0.1.0/24"]
                SG[Security Group - HTTP 80]
                EC2[EC2 - Amazon Linux 2023]
                NGINX[Nginx Web Server]
                EBS[Encrypted EBS]
            end
        end

        S3[Private S3 Bucket]
        CONFIG[config/app.json]
    end

    User --> SSO
    SSO --> SSM
    SSM <-->|Secure session| EC2
    User -->|HTTP - Restricted IP| IGW
    IGW --- RT
    RT --- Subnet
    SG -.->|Controls traffic| EC2
    EC2 --> NGINX
    EC2 --- EBS
    EC2 -.->|Assumes role| IAM
    EC2 -->|s3:GetObject| S3
    IAM -.->|Authorizes access| CONFIG
    S3 --- CONFIG
```
The infrastructure includes:

- Custom VPC and public subnet
- Internet Gateway and route tables
- Security Group with restricted HTTP access
- EC2 instance running Amazon Linux 2023
- Nginx web server
- AWS Systems Manager Session Manager
- IAM roles and instance profiles
- Private S3 bucket
- Encrypted EBS storage
- Modular Terraform configuration

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS EC2 | Compute |
| AWS VPC | Networking |
| AWS IAM | Identity and access management |
| AWS S3 | Application configuration storage |
| AWS SSM | Secure instance access |
| AWS STS | Identity verification |
| Terraform | Infrastructure as Code |
| Linux | System administration |
| AWS CLI | Cloud administration and diagnostics |
| Git | Version control |

## Project Structure

- `main.tf` – Infrastructure orchestration
- `providers.tf` – AWS provider configuration
- `variables.tf` – Input variables
- `outputs.tf` – Infrastructure outputs
- `terraform.tfvars.example` – Example configuration
- `modules/vpc/` – Network infrastructure
- `modules/security/` – Security groups
- `modules/ec2/` – Compute infrastructure
- `modules/iam/` – IAM roles and policies
- `modules/s3/` – Private object storage
- `labs/` – Incident investigation reports

## Troubleshooting Labs

| Lab | Incident | Category | Status |
|---|---|---|---|
| LAB-01 | Nginx service failure | Linux / Application | Completed |
| LAB-02 | Security Group misconfiguration | Network Security | Completed |
| LAB-03 | Route Table misconfiguration | Networking | Completed |
| [LAB-04](labs/LAB-04-IAM-Access-Denied.md) | IAM Access Denied | Cloud Security | Completed |

### LAB-01 – Service Failure

- Simulated an Nginx service failure.
- Investigated service health.
- Identified the inactive service.
- Restored application availability.

### LAB-02 – Security Group Misconfiguration

- Simulated restricted HTTP connectivity.
- Investigated inbound traffic rules.
- Identified the Security Group misconfiguration.
- Restored application access.

### LAB-03 – Route Table Misconfiguration

- Removed the default route to the Internet Gateway.
- Investigated public connectivity failure.
- Identified the missing route.
- Restored network connectivity.

### LAB-04 – IAM Access Denied

- Investigated an EC2 application receiving HTTP 403 from Amazon S3.
- Verified the active IAM identity using AWS STS.
- Investigated managed and inline IAM policies.
- Verified S3 object availability.
- Implemented a resource-specific IAM policy using Terraform.
- Validated least privilege through positive and negative access tests.
- Resolved an unexpected EC2 replacement caused by Terraform module dependencies.

[Read the full incident investigation report](labs/LAB-04-IAM-Access-Denied.md)

## Troubleshooting Methodology

1. Reproduce the reported issue.
2. Collect diagnostic evidence.
3. Identify the affected component.
4. Formulate and test hypotheses.
5. Determine the root cause.
6. Implement a targeted remediation.
7. Validate functionality and security.
8. Document the incident.

## Security Features

- Least privilege IAM permissions
- Temporary IAM role credentials
- AWS IAM Identity Center authentication
- SSM Session Manager instead of SSH
- No inbound SSH access
- Restricted HTTP access
- IMDSv2 enforcement
- Private S3 storage
- S3 Block Public Access
- Server-side encryption
- Encrypted EBS volumes
- Infrastructure changes managed through Terraform

## Deployment

### Prerequisites

- AWS account
- Configured AWS CLI credentials or IAM Identity Center profile
- Terraform
- AWS CLI v2
- Session Manager plugin
- Git

### Configuration

Clone the repository:

```bash
git clone https://github.com/atkutes/aws-terraform-breakfix-lab.git
cd aws-terraform-breakfix-lab
```

Create a local `terraform.tfvars` file using `terraform.tfvars.example` as a template.

Replace the example IP address with your own public IPv4 address using CIDR notation `/32`.

Authenticate to AWS using your configured profile.

### Deploy Infrastructure

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

### Connect to EC2

```bash
aws ssm start-session --target INSTANCE_ID --region eu-north-1
```

Replace `INSTANCE_ID` with the value returned by `terraform output`.

## Reproduce LAB-04

The current Terraform configuration contains the resolved IAM policy.

To reproduce the original incident:

1. Remove the `aws_iam_role_policy.s3_read_config` resource from the IAM module.
2. Review and apply the Terraform changes.
3. Connect to the EC2 instance through Session Manager.
4. Attempt to retrieve `config/app.json` from the S3 bucket.
5. Investigate the resulting access denial.
6. Restore the IAM policy.
7. Validate the remediation.

## Cleanup

Review the destruction plan:

```bash
terraform plan -destroy
```

Remove the laboratory infrastructure:

```bash
terraform destroy
```

AWS resources may incur charges while deployed.

## Repository Security

Sensitive local configuration, Terraform state files, private keys, and credential files must not be committed to version control.

The repository includes a `.gitignore` configuration and an example variables file.

## Key Skills Demonstrated

- AWS cloud infrastructure
- Cloud support and troubleshooting
- IAM security investigation
- Root cause analysis
- Least privilege implementation
- AWS CLI diagnostics
- Linux administration
- Network troubleshooting
- Terraform dependency management
- Incident documentation

## Roadmap

- LAB-05 – EC2 to RDS connectivity troubleshooting
- LAB-06 – Application Load Balancer troubleshooting
- LAB-07 – DNS resolution troubleshooting
- LAB-08 – CloudWatch monitoring and investigation
- LAB-09 – CloudTrail security investigation
- LAB-10 – Python-based cloud troubleshooting automation

## Author

Andrius

Focused on Cloud Engineering, Cloud Support, and Cloud Security.

This project is a practical learning environment designed to demonstrate cloud infrastructure troubleshooting and secure incident remediation.