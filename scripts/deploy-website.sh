#!/bin/bash

set -euo pipefail

BUCKET_NAME="${1:?Usage: $0 <bucket-name>}"
WEB_ROOT="/usr/share/nginx/html"

echo "Verifying AWS identity..."
aws sts get-caller-identity

echo "Checking S3 bucket access..."
aws s3 ls "s3://${BUCKET_NAME}/"

echo "Synchronizing website files..."
sudo aws s3 sync "s3://${BUCKET_NAME}/" "$WEB_ROOT/"

echo "Configuring file permissions..."
sudo find "$WEB_ROOT" -type d -exec chmod 755 {} \;
sudo find "$WEB_ROOT" -type f -exec chmod 644 {} \;

echo "Validating Nginx configuration..."
sudo nginx -t

sudo systemctl reload nginx

echo "Verifying website..."
curl -fsS http://localhost/ > /dev/null

echo "Website deployment completed successfully."
