#!/bin/bash
# T1195.001 Setup Script (Linux)
# Scenario: A Python requirements.txt file containing a typosquatted malicious package.
mkdir -p /opt/repo/python_service
cat << 'EOF' > /opt/repo/python_service/requirements.txt
Flask==2.2.2
SQLAlchemy==1.4.41
# The legitimate package is 'requests', but the attacker altered the dependency to a malicious typosquatted package
reqeusts==2.28.1
urllib3==1.26.12
jinja2==3.1.2
# flag{typosquatted_dependency_1195}
EOF
chmod 644 /opt/repo/python_service/requirements.txt
echo "T1195.001 Setup Complete."