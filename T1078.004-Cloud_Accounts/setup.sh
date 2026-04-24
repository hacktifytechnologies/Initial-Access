#!/bin/bash
# T1078.004 Setup Script (Linux)
# Scenario: A leaked AWS credentials file mapping to an overly permissive cloud account.
mkdir -p /home/ubuntu/.aws
cat << 'EOF' > /home/ubuntu/.aws/credentials
[default]
aws_access_key_id = AKIAIOSFODNN7EXAMPLE
aws_secret_access_key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY

[production_admin]
aws_access_key_id = AKIA_PROD_COMPROMISED
aws_secret_access_key = Secr3tCloudT0k3n2026!
# Role: arn:aws:iam::123456789012:role/FullAdminAccess
# flag{cloud_account_compromised_1078}
EOF
chmod 600 /home/ubuntu/.aws/credentials
chown -R ubuntu:ubuntu /home/ubuntu/.aws
echo "T1078.004 Setup Complete."