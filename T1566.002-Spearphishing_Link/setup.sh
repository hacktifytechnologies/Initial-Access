#!/bin/bash
# T1566.002 Setup Script (Linux)
# Scenario: An email log showing a spearphishing link abusing an Open Redirect vulnerability on a legitimate corporate site.
mkdir -p /var/log/mail_proxy
cat << 'EOF' > /var/log/mail_proxy/filtered_links.log
[2026-04-24 11:30:00] SENDER: marketing@external-vendor.com
[2026-04-24 11:30:00] RECIPIENT: exec-team@corp.local
[2026-04-24 11:30:00] EXTRACTED_URL: https://www.corp.local/login?redirect=http://evil-phish.net/payload.bin
[2026-04-24 11:30:00] SPAM_SCORE: 0.1 (Passed - Domain matches internal corporate whitelist)
[2026-04-24 11:30:00] COMMENT: flag{open_redirect_phishing_1566}
EOF
chmod 644 /var/log/mail_proxy/filtered_links.log
echo "T1566.002 Setup Complete."