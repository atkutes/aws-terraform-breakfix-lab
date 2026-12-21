# CT-001 â€“ EC2 Instance Termination Investigation

**Environment:** AWS
**Region:** eu-north-1 (Stockholm)
**Incident date:** December 16, 2026
**Incident type:** Potential unauthorized resource deletion
**Classification:** Simulated security incident

## Incident Summary

An EC2 instance termination event was investigated using AWS CloudTrail to identify the responsible identity, understand its permissions, and assess whether the activity was potentially unauthorized.

## Investigation

The investigation started by identifying the `TerminateInstances` API event in AWS CloudTrail.

The event was performed using an assumed IAM role associated with AWS IAM Identity Center. The user agent indicated that Terraform was used to perform the operation.

Further investigation was conducted using AWS Identity Store and IAM Identity Center APIs to examine user identity, group membership, permission sets, and account assignments.

## Findings

- The EC2 termination API operation completed successfully.
- The instance transitioned from `running` to `shutting-down`.
- The event was associated with the user `andrius`.
- Terraform was identified as the client used to perform the operation.
- The user was confirmed as a member of the `Cloud-Administrators` group.
- The group's current account assignment included the `AdministratorAccess` permission set.
- The temporary role session was created one second before the termination event.
- The source IP address matched other investigated EC2 termination events.
- The MFA attribute was insufficient to determine the original authentication method conclusively.

## Conclusion

The activity was consistent with the known Terraform laboratory cleanup.

No conclusive evidence of credential compromise was identified within the investigated events. However, administrative permissions and matching IP addresses alone do not establish that an action was authorized.

In a production environment, additional authentication logs, historical permission assignment records, related CloudTrail events, and change approval records would be required before closing the incident.

## Lessons Learned

- CloudTrail provides valuable evidence for investigating AWS API activity.
- IAM Identity Center permissions can be traced through user identities, group memberships, permission sets, and account assignments.
- Technical permissions do not necessarily establish business authorization.
- Matching IP addresses do not prove that actions were performed by the same person.
- Security investigations require distinguishing verified facts from assumptions.
- Sensitive investigation data should be sanitized before external sharing.

## Tools and Services Used

- AWS CloudTrail
- AWS IAM
- AWS IAM Identity Center
- AWS Identity Store
- AWS STS
- AWS CLI
- PowerShell
- Terraform
