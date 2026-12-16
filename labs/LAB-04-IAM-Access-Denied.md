# LAB-04 – IAM Access Denied Troubleshooting

## 1. Incident Overview

| Field | Details |
|---|---|
| Incident ID | INC-004 |
| Severity | P2 – High (simulated) |
| Environment | Development |
| AWS Region | eu-north-1 |
| Services | EC2, S3, IAM, STS, SSM |
| Infrastructure | Terraform |
| Status | Resolved |

## 2. Problem Description

An application running on an EC2 instance was unable to retrieve its configuration file from a private S3 bucket.

The request returned a `403 Forbidden` error.

## 3. Initial Hypotheses

- The EC2 IAM role lacks the required S3 permissions.
- The requested S3 object does not exist.
- The application is using an incorrect IAM identity.

## 4. Investigation

The following diagnostic steps were performed:

1. Reproduced the error using the AWS CLI from the EC2 instance.
2. Identified the active IAM identity using `aws sts get-caller-identity`.
3. Inspected attached IAM policies using `aws iam list-attached-role-policies`.
4. Checked inline policies using `aws iam list-role-policies`.
5. Verified the S3 object using `aws s3api head-object` with administrative credentials.

## 5. Root Cause

The EC2 IAM role had the `AmazonSSMManagedInstanceCore` policy attached but lacked the `s3:GetObject` permission required to retrieve the application configuration file.

The S3 object existed and was accessible using administrative credentials.

## 6. Resolution

Implemented a custom inline IAM policy using Terraform.

The policy grants only:

- Action: `s3:GetObject`
- Resource: the specific `config/app.json` object

The solution follows the principle of least privilege without granting unnecessary bucket-level permissions or public access.

## 7. Additional Terraform Issue

During remediation, Terraform unexpectedly planned to replace the EC2 instance.

The root cause was a broad module-level `depends_on` declaration, which deferred the AMI data source lookup until apply.

Removing the unnecessary explicit dependency allowed Terraform to use implicit resource dependencies.

The corrected plan contained:

`Plan: 1 to add, 0 to change, 0 to destroy.`

The existing EC2 instance was preserved.

## 8. Validation

| Test | Expected Result | Actual Result |
|---|---|---|
| Download configuration file | Success | PASS |
| List S3 bucket | AccessDenied | PASS |
| Upload new object | AccessDenied | PASS |
| Preserve existing EC2 instance | No replacement | PASS |

## 9. Security Best Practices

- Least privilege IAM permissions
- Temporary IAM role credentials
- Private S3 bucket
- S3 Block Public Access
- Server-side encryption
- IMDSv2 enforcement
- Encrypted EBS storage
- SSM Session Manager instead of SSH
- Infrastructure as Code

## 10. Lessons Learned

- HTTP 403 does not always identify the exact root cause.
- IAM identity should be verified before modifying permissions.
- Managed and inline IAM policies must both be investigated.
- Successful remediation requires positive and negative security tests.
- Unnecessary Terraform dependencies can cause unexpected resource replacement.

## 11. Cleanup

All laboratory infrastructure was removed using `terraform destroy` to prevent unnecessary AWS costs.

## Final Status

**RESOLVED – Application access restored and least privilege validated.**