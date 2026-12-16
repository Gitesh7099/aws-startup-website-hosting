# AWS Startup Website Hosting - Architecture

```mermaid
flowchart TD
    USER["User / Web Browser"]

    subgraph AWS["AWS Cloud"]
        SG["EC2 Security Group"]
        EC2["Amazon EC2"]
        NGINX["Nginx Web Server"]
        WEB["DriveEasy Website"]
        IAM["IAM Role - S3 Read Only"]
        S3["Private Amazon S3 Bucket"]

        SG --> EC2
        EC2 --> NGINX
        NGINX --> WEB
        EC2 -.->|"Assumes Role"| IAM
        IAM -.->|"Authorizes S3 Access"| S3
        EC2 -->|"AWS CLI - Retrieve Assets"| S3
    end

    USER -->|"HTTP - Port 80"| SG

    classDef compute fill:#ed7100,color:#fff
    classDef storage fill:#3f8624,color:#fff
    classDef security fill:#c925d1,color:#fff
    classDef application fill:#1565c0,color:#fff

    class EC2 compute
    class S3 storage
    class IAM,SG security
    class NGINX,WEB application
```

## Architecture Workflow

1. Website assets are uploaded to a private S3 bucket.
2. An IAM role provides EC2 with read-only S3 access.
3. EC2 retrieves website files using the AWS CLI.
4. Nginx serves the website from its local web directory.
5. Users access the website through the EC2 public IP.

## Security Architecture

- SSH access restricted to the administrator's IP.
- Public HTTP access through port 80.
- S3 Block Public Access enabled.
- IAM role-based authentication without static access keys.
- Bucket-specific IAM permissions as a proposed improvement.

## Deployment Approach

The original project used manual S3 file copying.
The repository provides a reusable S3 synchronization
script as an additional improvement.
