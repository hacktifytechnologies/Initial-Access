#!/bin/bash
# T1199 Setup Script (Linux)
# Scenario: A compromised SSH authorized_keys entry explicitly tied to a trusted third-party vendor.
useradd -m -s /bin/bash vendor_support
mkdir -p /home/vendor_support/.ssh
# Insert a backdoored SSH key assigned to a trusted vendor
cat << 'EOF' > /home/vendor_support/.ssh/authorized_keys
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC...[SIMULATED_KEY]... admin@vendor-managed-services.local flag{trusted_vendor_compromise_1199}
EOF
chmod 700 /home/vendor_support/.ssh
chmod 600 /home/vendor_support/.ssh/authorized_keys
chown -R vendor_support:vendor_support /home/vendor_support/.ssh
echo "T1199 Setup Complete."