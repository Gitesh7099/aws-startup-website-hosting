# Startup Website Hosting on AWS

![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![EC2](https://img.shields.io/badge/Compute-EC2-orange)
![S3](https://img.shields.io/badge/Storage-S3-green)
![IAM](https://img.shields.io/badge/Security-IAM-red)
![Nginx](https://img.shields.io/badge/Web_Server-Nginx-green)
![Linux](https://img.shields.io/badge/OS-Linux-blue)

## Project Overview

A cloud-based website hosting project demonstrating
the deployment of a DriveEasy car rental website
using Amazon EC2, Amazon S3, IAM and Nginx.

The project focuses on cloud infrastructure,
secure resource access, Linux administration
and website deployment.

## Architecture

```mermaid
flowchart TD
    USER["User / Browser"]
    SG["Security Group"]
    EC2["Amazon EC2"]
    NGINX["Nginx Web Server"]
    WEB["DriveEasy Website"]
    IAM["IAM Role"]
    S3["Private S3 Bucket"]

    USER -->|"HTTP :80"| SG
    SG --> EC2
    EC2 --> NGINX
    NGINX --> WEB
    EC2 -.->|"Assumes Role"| IAM
    IAM -.->|"Read Permissions"| S3
    EC2 -->|"AWS CLI"| S3

    classDef compute fill:#ed7100,color:#fff
    classDef storage fill:#3f8624,color:#fff
    classDef security fill:#c925d1,color:#fff
    classDef app fill:#1565c0,color:#fff

    class EC2 compute
    class S3 storage
    class IAM,SG security
    class NGINX,WEB app
```

## Technology Stack

| Category | Technology |
|---|---|
| Cloud Provider | Amazon Web Services |
| Compute | Amazon EC2 |
| Object Storage | Amazon S3 |
| Access Management | AWS IAM |
| Web Server | Nginx |
| Operating System | Amazon Linux |
| Frontend | HTML, CSS, JavaScript |
| Automation | Bash, AWS CLI |
| Version Control | Git, GitHub |

## Key Features

- Website hosting on Amazon EC2
- Private S3 bucket for website assets
- IAM role-based authentication
- IP-restricted SSH access
- Nginx web server configuration
- Reusable website deployment scripts
- Bucket-specific IAM policy template
- Infrastructure and implementation documentation

## Security Configuration

| Service | Port | Source |
|---|---|---|
| SSH | 22 | Administrator IP only |
| HTTP | 80 | Public |
| HTTPS | 443 | Public when TLS is configured |

S3 Block Public Access remains enabled.

EC2 retrieves website assets using IAM role
permissions instead of hardcoded AWS credentials.

## Repository Structure

```text
aws-startup-website-hosting/
├── architecture/
│   └── architecture.md
├── docs/
│   └── implementation-guide.md
├── ec2/
│   └── security-group.md
├── iam/
│   ├── trust-policy.json
│   └── s3-readonly-policy.json
├── scripts/
│   ├── install-nginx.sh
│   └── deploy-website.sh
├── screenshots/
├── website/
│   ├── index.html
│   ├── style.css
│   └── app.js
├── .gitignore
└── README.md
```

## Deployment Documentation

- [Architecture Diagram](architecture/architecture.md)
- [Implementation Guide](docs/implementation-guide.md)
- [EC2 Security Configuration](ec2/security-group.md)
- [IAM Trust Policy](iam/trust-policy.json)
- [S3 Read-Only Policy](iam/s3-readonly-policy.json)
- [Nginx Installation Script](scripts/install-nginx.sh)
- [Website Deployment Script](scripts/deploy-website.sh)

## Key Learnings

- AWS cloud infrastructure configuration
- EC2 instance provisioning and administration
- IAM roles and access management
- Amazon S3 object storage
- Security group configuration
- Nginx website hosting
- AWS CLI and Bash scripting
- Cloud infrastructure troubleshooting

## Implementation Status

The original project demonstrated website hosting
on EC2 with manual S3 asset retrieval.

This repository includes a recreated frontend,
bucket-specific IAM policy and reusable S3
synchronization scripts as additional improvements.

The reference scripts require runtime validation
on an Amazon Linux 2023 EC2 instance.

## Author

**Gitesh Deshmukh**

Linux System Administration | Cloud | DevOps

- [GitHub](https://github.com/Gitesh7099)
- [LinkedIn](https://www.linkedin.com/in/gitesh-deshmukh-037b5231b)
- [Original LinkedIn Project](https://www.linkedin.com/posts/gitesh-deshmukh-037b5231b_startup-website-hosting-activity-7447489958078144513-eRmm)
