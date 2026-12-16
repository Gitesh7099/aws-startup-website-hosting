# EC2 Instance and Security Group Configuration

## EC2 Configuration

| Parameter | Configuration |
|---|---|
| Instance Name | Startup Website Hosting |
| Operating System | Amazon Linux 2023 |
| Instance Type | t3.micro (reference) |
| IAM Role | EC2-S3-Access-Role |
| Public IP | Enabled |
| Web Server | Nginx |

## Inbound Security Group Rules

| Protocol | Port | Source | Purpose |
|---|---|---|---|
| TCP | 22 | My IP /32 | Secure SSH access |
| TCP | 80 | 0.0.0.0/0 | Public website access |
| TCP | 443 | 0.0.0.0/0 | HTTPS access when configured |

## Outbound Rules

Allow outbound traffic for package installation,
AWS API communication and S3 asset retrieval.

## Security Best Practices

- Restrict SSH access to the administrator's IP address.
- Use IAM roles instead of static AWS access keys.
- Keep S3 Block Public Access enabled.
- Use bucket-specific IAM permissions.
- Enable IMDSv2 for EC2 instance metadata.
- Configure TLS before serving HTTPS traffic.
- Remove unused security group rules.

## Verification

Check the Nginx service:

```bash
sudo systemctl status nginx
```

Verify HTTP connectivity:

```bash
curl -I http://localhost
```

Verify IAM identity:

```bash
aws sts get-caller-identity
```

Verify S3 connectivity:

```bash
aws s3 ls s3://YOUR-WEBSITE-BUCKET/
```

## Implementation Notes

The original project allowed ports 22, 80 and 443.
SSH access was restricted to the administrator's IP.

The original website was verified using HTTP.
TLS, IMDSv2 and bucket-specific permissions are
recommended security improvements.
