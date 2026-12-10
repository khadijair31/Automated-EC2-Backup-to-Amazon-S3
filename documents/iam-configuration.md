
# IAM Configuration for EC2 Backup Project

## Overview

AWS Identity and Access Management (IAM) controls access to AWS resources. In this project, IAM is used to manage permissions for the EC2 instance and Amazon S3 bucket.

The goal is to follow the principle of least privilege by granting only the permissions required for the backup project.

## Step 1: Open IAM

1. Sign in to the AWS Management Console.
2. Search for **IAM**.
3. Open the IAM dashboard.
4. Select **Roles** from the navigation menu.
5. Click **Create role**.

## Step 2: Configure the Role

1. Select **AWS service** as the trusted entity type.
2. Select **EC2** as the use case.
3. Click **Next**.
4. Attach an appropriate permissions policy for the S3 bucket.
5. Review the configuration.

Suggested role name:

`EC2-S3-Backup-Role`

## Step 3: Attach the Role to EC2

1. Open the EC2 dashboard.
2. Select your EC2 instance.
3. Choose **Actions → Security → Modify IAM role**.
4. Select `EC2-S3-Backup-Role`.
5. Save the changes.

## Step 4: Verify the Configuration

1. Open the EC2 instance details.
2. Locate the IAM role information.
3. Confirm that the correct role is attached.

## Security Best Practices

- Follow the principle of least privilege.
- Grant access only to the required S3 bucket.
- Avoid storing AWS access keys or secret keys on the EC2 instance.
- Review IAM permissions periodically.

## Learning Outcomes

- Understanding IAM roles.
- Understanding EC2 and IAM integration.
- Learning AWS access management.
- Applying least-privilege security principles.
