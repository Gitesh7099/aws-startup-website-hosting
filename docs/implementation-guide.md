# Startup Website Hosting on AWS

## 1. Objective

Host the DriveEasy website on Amazon EC2 using Nginx,
with static website assets stored in a private S3 bucket
and secure access through an IAM role.

## 2. Prerequisites

- AWS account
- Amazon Linux 2023 EC2 instance
- Private S3 bucket
- IAM role with S3 read permissions
- SSH access to EC2

## 3. IAM Role Configuration

1. Open AWS Console > IAM > Roles.
2. Create a role with EC2 as the trusted service.
3. Configure S3 read-only permissions.
4. Name the role EC2-S3-Access-Role.

The original project used AmazonS3ReadOnlyAccess.

The bucket-specific policy provided in the iam/
directory is a recommended security improvement.

## 4. EC2 Instance Configuration

1. Launch an Amazon Linux 2023 instance.
2. Attach the IAM instance profile.
3. Enable public IPv4 access.
4. Configure security group rules.

| Port | Source | Purpose |
|---|---|---|
| 22 | My IP | SSH |
| 80 | Anywhere | HTTP |
| 443 | Anywhere | HTTPS when configured |

## 5. Install Nginx

Execute on the EC2 instance:

```bash
bash scripts/install-nginx.sh
```

Verify:

```bash
systemctl status nginx
aws --version
```

## 6. Configure S3 Bucket

1. Create an S3 bucket with a globally unique name.
2. Keep Block Public Access enabled.
3. Upload the contents of the website/ directory.
4. Verify that index.html, style.css and app.js exist
   at the bucket root.

## 7. Deploy Website

Execute on EC2:

```bash
bash scripts/deploy-website.sh YOUR-BUCKET-NAME
```

The script synchronizes website assets from S3
to the Nginx document root.

## 8. Verification

```bash
aws sts get-caller-identity
aws s3 ls s3://YOUR-BUCKET-NAME/
sudo nginx -t
systemctl is-active nginx
curl -I http://localhost
```

Open the website using:

http://EC2-PUBLIC-IP

## 9. Troubleshooting

| Issue | Possible Cause |
|---|---|
| S3 Access Denied | Incorrect IAM permissions |
| Website unavailable | Security group or Nginx service |
| SSH timeout | Incorrect source IP or network configuration |
| Missing CSS or JS | Incorrect S3 object paths |
| HTTP 403 | Incorrect file permissions |

## 10. Security Best Practices

- Private S3 bucket
- IAM role-based authentication
- Restricted SSH access
- Bucket-specific read-only permissions
- No hardcoded AWS credentials
- HTTPS recommended for production

## 11. Implementation Notes

The original project used manual S3 file copying.

The repository includes a recreated website,
reusable deployment scripts and improved IAM policies.

These enhancements require runtime validation on EC2.

Do not execute AWS deployment scripts on the
Killercoda Kubernetes control plane.

Delete unused AWS resources after testing to avoid
unnecessary charges.
