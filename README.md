# AWS Cloud Security & Break-Fix Lab

A hands-on AWS cloud security, infrastructure troubleshooting, and incident investigation project built with Terraform.

The project focuses on deploying AWS infrastructure, simulating infrastructure failures and security incidents, investigating their root causes, implementing secure solutions, and validating the results.

## Project Objectives

- Develop practical AWS cloud security skills.
- Investigate infrastructure and access-related incidents.
- Understand AWS IAM and least privilege principles.
- Analyze security events using AWS CloudTrail.
- Troubleshoot network and application connectivity issues.
- Implement secure infrastructure using Terraform.
- Document investigation findings and remediation steps.
- Develop practical cloud incident response skills.

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS EC2 | Compute infrastructure |
| Amazon VPC | Network infrastructure |
| Amazon S3 | Object storage and access control |
| AWS IAM | Identity and access management |
| AWS IAM Identity Center | Centralized identity management |
| AWS STS | Temporary security credentials |
| AWS CloudTrail | API activity and incident investigation |
| AWS Systems Manager | Secure instance access |
| Terraform | Infrastructure as Code |
| AWS CLI | Infrastructure and security investigation |
| PowerShell | Command-line operations |
| Git & GitHub | Version control and documentation |
| Nginx | Web application testing |

## Infrastructure Architecture

```mermaid
flowchart TD
    User[Authorized User]
    Internet[Internet]
    IGW[Internet Gateway]

    subgraph AWS["AWS Cloud"]
        subgraph VPC["VPC - 10.0.0.0/16"]
            RT[Public Route Table]

            subgraph Public["Public Subnet - 10.0.1.0/24"]
                SG[Security Group]
                EC2[EC2 Instance - Nginx]
            end
        end

        IAM[IAM Instance Role]
        S3[Private S3 Bucket]
        SSM[AWS Systems Manager]
        CT[AWS CloudTrail]
        SSO[IAM Identity Center]
    end

    User --> Internet
    Internet --> IGW
    IGW --> RT
    RT --> SG
    SG --> EC2

    EC2 -. Instance Profile .-> IAM
    EC2 -->|Authorized GetObject| S3
    EC2 <-->|SSM Agent| SSM

    User --> SSO
    SSO -->|Temporary Credentials| User
    User -->|Session Manager| SSM
    User -. AWS API Activity .-> CT
```

## Repository Structure

```text
aws-terraform-breakfix-lab/
├── modules/
│   ├── vpc/
│   ├── security/
│   ├── ec2/
│   ├── iam/
│   └── s3/
├── labs/
│   └── LAB-04-IAM-Access-Denied.md
├── investigations/
│   └── CT-001-EC2-Termination.md
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
└── README.md
```

## Infrastructure Break-Fix Labs

| Lab | Scenario | Focus Area | Status |
|---|---|---|---|
| LAB-01 | Nginx Service Failure | Application Troubleshooting | Completed |
| LAB-02 | Security Group Misconfiguration | Network Security | Completed |
| LAB-03 | Route Table Misconfiguration | Network Troubleshooting | Completed |
| LAB-04 | IAM Access Denied | Identity and Access Management | Completed |
| LAB-05 | IAM Excessive Permissions | Least Privilege | Planned |
| LAB-06 | S3 Data Exposure | Data Security | Planned |
| LAB-07 | VPC Security Investigation | Network Security | Planned |
| LAB-08 | CloudWatch Security Monitoring | Security Monitoring | Planned |
| LAB-09 | CloudTrail Incident Investigation | Incident Response | Planned |
| LAB-10 | GuardDuty Incident Response | Threat Detection | Planned |

### LAB-01 – Nginx Service Failure

**Scenario:** The web application becomes unavailable because the Nginx service is stopped.

**Investigation areas:**

- EC2 instance connectivity
- Linux service management
- Application availability
- Service recovery

### LAB-02 – Security Group Misconfiguration

**Scenario:** HTTP traffic is blocked by an incorrect security group configuration.

**Investigation areas:**

- Security group inbound rules
- Network access control
- HTTP connectivity
- Infrastructure configuration

### LAB-03 – Route Table Misconfiguration

**Scenario:** The EC2 instance loses internet connectivity because of an incorrect routing configuration.

**Investigation areas:**

- VPC routing
- Internet Gateway configuration
- Public subnet connectivity
- Route table troubleshooting

### LAB-04 – IAM Access Denied

**Scenario:** An EC2 instance cannot retrieve an application configuration file from Amazon S3.

**Investigation areas:**

- IAM role identification
- STS caller identity
- IAM permission analysis
- S3 object access
- Least privilege remediation
- Terraform dependency management

**Resolution:** Implemented a resource-specific IAM policy granting only the required `s3:GetObject` permission.

Positive and negative access tests were performed to validate the solution.

[Read the full LAB-04 report](labs/LAB-04-IAM-Access-Denied.md)

## Security Incident Investigations

### CT-001 – EC2 Instance Termination Investigation

A simulated security incident investigating an EC2 instance termination recorded in AWS CloudTrail.

The investigation focused on identifying the responsible identity, tracing administrative permissions, analyzing session information, and assessing whether the activity was potentially unauthorized.

**Investigation areas:**

- CloudTrail API event analysis
- JSON log analysis
- IAM role identification
- Identity Center user identification
- Group membership investigation
- Permission set analysis
- Account assignment verification
- Temporary session analysis
- Source IP correlation
- Incident assessment

**Investigation outcome:**

The activity was consistent with the known Terraform laboratory cleanup. The investigation also demonstrated why administrative permissions and matching source IP addresses are insufficient to establish that an action was authorized.

Additional evidence would be required before closing an equivalent incident in a production environment.

[Read the full CT-001 investigation report](investigations/CT-001-EC2-Termination.md)

## Investigation Methodology

The project follows a structured troubleshooting and security investigation workflow:

```mermaid
flowchart TD
    A[Detect or Identify Issue] --> B[Collect Evidence]
    B --> C[Analyze Logs and Configuration]
    C --> D[Develop Hypotheses]
    D --> E[Identify Root Cause or Assess Activity]
    E --> F[Implement Remediation if Required]
    F --> G[Validate Results]
    G --> H[Document Findings]
    H --> I[Identify Preventive Measures]
```

## Security Principles

The infrastructure and investigation exercises apply the following security principles:

- Least privilege access
- Role-based access control
- Temporary security credentials
- IAM Identity Center authentication
- Resource-specific IAM policies
- S3 Block Public Access
- Encrypted EBS volumes
- IMDSv2 enforcement
- Restricted security group ingress
- Secure EC2 access through AWS Systems Manager
- No inbound SSH access
- Positive and negative permission testing
- Sensitive log data sanitization
- Evidence-based incident assessment

## Deployment

### Prerequisites

- AWS account
- AWS CLI v2
- Terraform 1.5 or newer
- Git
- Session Manager plugin
- AWS credentials or an IAM Identity Center profile

### 1. Clone the Repository

```bash
git clone https://github.com/atkutes/aws-terraform-breakfix-lab.git
cd aws-terraform-breakfix-lab
```

### 2. Authenticate with AWS

Configure an IAM Identity Center profile if one is not already available.

```bash
aws configure sso
```

Example using PowerShell:

```powershell
$env:AWS_PROFILE = "cloud-lab"
aws sso login
aws sts get-caller-identity
```

### 3. Configure Terraform Variables

Copy the example configuration.

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

Update `terraform.tfvars` with your public IP address in CIDR notation.

```hcl
my_ip = "YOUR_PUBLIC_IP/32"
```

Do not commit your personal Terraform variable files.

### 4. Initialize and Deploy

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Review the Terraform plan before approving deployment.

### 5. Connect to the EC2 Instance

```powershell
aws ssm start-session `
  --target (terraform output -raw instance_id) `
  --region eu-north-1
```

Wait until the instance is available in Systems Manager.

### 6. Clean Up Resources

```bash
terraform destroy
```

Always review the destruction plan before approving it.

## Cost Management

This project is designed for temporary learning environments.

- Deploy resources only when required.
- Review AWS service pricing before enabling additional services.
- Monitor AWS billing and budget alerts.
- Destroy unused infrastructure after completing exercises.
- Verify that resources have been removed.

AWS budgets provide monitoring and alerts but do not automatically prevent all additional charges.

## Data Protection

Sensitive information must not be committed to this repository.

This includes:

- AWS access keys and secret keys
- Session tokens
- Personal AWS account identifiers
- Personal IP addresses
- Raw CloudTrail investigation logs
- Terraform state files
- Personal Terraform variable files
- Environment files containing credentials

Investigation reports should contain only the information required to explain the methodology, findings, and conclusions.

## Learning Roadmap

The project will continue to expand across the following areas:

- [x] AWS infrastructure deployment
- [x] Linux application troubleshooting
- [x] VPC connectivity troubleshooting
- [x] IAM access denied investigation
- [x] Least privilege implementation
- [x] Initial CloudTrail incident investigation
- [ ] Excessive IAM permission analysis
- [ ] IAM Access Analyzer
- [ ] S3 data exposure investigation
- [ ] VPC security investigation
- [ ] CloudWatch security monitoring
- [ ] Advanced CloudTrail investigation
- [ ] GuardDuty threat detection
- [ ] AWS Security Hub
- [ ] Security investigation automation with Python

## Project Focus

This is an ongoing personal learning and portfolio project focused on:

**AWS Cloud Security | Cloud Troubleshooting | Incident Response | IAM | Terraform**

The scenarios are performed in controlled learning environments and are intended to develop practical cloud engineering and security investigation skills.

## Author

Andrius Zemaitis

GitHub: [atkutes](https://github.com/atkutes)
