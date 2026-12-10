
# Amazon S3 Configuration

## Overview

Amazon Simple Storage Service (S3) is used to store backup files generated during this project.

The S3 bucket provides durable object storage for Linux server backup archives.

## Bucket Information

| Setting | Configuration |
|---|---|
| Service | Amazon S3 |
| Bucket Name | ec2-linux-backup-12 |
| Region | US East (N. Virginia) |
| Region Code | us-east-1 |
| Access | Private |
| Block Public Access | Enabled |

## Step 1: Create an S3 Bucket

1. Sign in to the AWS Management Console.
2. Search for **S3**.
3. Select **Create bucket**.
4. Enter the bucket name:

   `ec2-linux-backup-12`

5. Select the AWS Region:

   `US East (N. Virginia)`

6. Keep **Block all public access** enabled.
7. Review the remaining settings.
8. Click **Create bucket**.

## Step 2: Configure Bucket Security

1. Open the newly created bucket.
2. Navigate to the **Permissions** tab.
3. Confirm that Block Public Access is enabled.
4. Keep the bucket private.
5. Review the bucket policy and permissions.

## Step 3: Upload Backup Files Manually

Backup files can be uploaded through the AWS Management Console.

1. Open the S3 dashboard.
2. Select the bucket `ec2-linux-backup-12`.
3. Click **Upload**.
4. Select **Add files** or **Add folder**.
5. Choose the backup archive from your computer.
6. Review the upload settings.
7. Click **Upload**.

## Step 4: Verify the Backup

1. Open the S3 bucket.
2. Check the Objects section.
3. Confirm that the uploaded backup file is visible.
4. Select the file to view its details.

## Security Best Practices

- Keep Block Public Access enabled.
- Do not make backup files publicly accessible.
- Use appropriate IAM permissions.
- Enable encryption at rest.
- Consider enabling bucket versioning for additional protection.

## Learning Outcomes

- Understanding Amazon S3.
- Creating and configuring an S3 bucket.
- Uploading backup files through the AWS Console.
- Understanding S3 permissions and security.
