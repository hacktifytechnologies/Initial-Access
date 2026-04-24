#!/bin/bash
# T1133 Setup Script (Linux)
# Scenario: A misconfigured OpenVPN profile left on the system containing embedded credentials.
mkdir -p /opt/vpn_configs/
cat << 'EOF' > /opt/vpn_configs/backup_admin.ovpn
client
dev tun
proto udp
remote vpn.corp.local 1194
resolv-retry infinite
nobind
persist-key
persist-tun
cipher AES-256-CBC
auth SHA256

# AUTO-LOGIN CREDS CONFIGURED FOR INITIAL ACCESS
<auth-user-pass>
admin_remote
SuperSecr3tVPN2026!
</auth-user-pass>

# Admin note: flag{vpn_profile_credentials_1133}

<ca>
-----BEGIN CERTIFICATE-----
MIIB... (Simulated CA Data)
-----END CERTIFICATE-----
</ca>
EOF
chmod 644 /opt/vpn_configs/backup_admin.ovpn
echo "T1133 Setup Complete."