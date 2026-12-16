#!/bin/bash

set -euo pipefail

echo "Installing Nginx and AWS CLI..."

sudo dnf install -y nginx awscli

echo "Starting Nginx service..."

sudo systemctl enable --now nginx

echo "Verifying Nginx configuration..."

sudo nginx -t

sudo systemctl is-active nginx

echo "Verifying AWS CLI..."

aws --version

echo "Installation completed successfully."
