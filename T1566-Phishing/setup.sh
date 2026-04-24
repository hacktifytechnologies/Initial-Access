#!/bin/bash
# T1566 Setup Script (Linux)
# Scenario: A simulated mass phishing email (.eml) dump intended for credential harvesting.
mkdir -p /opt/email_investigation
cat << 'EOF' > /opt/email_investigation/urgent_update.eml
Return-Path: <admin@c0rp-update.local>
Received: from mail.c0rp-update.local (198.51.100.99)
From: "IT Service Desk" <it-support@corp.local>
To: all-employees@corp.local
Subject: URGENT: Required Password Reset (24 Hours Remaining)
Date: Fri, 24 Apr 2026 09:00:00 -0400
Content-Type: text/html; charset="UTF-8"

<html>
<body>
  <h2>Action Required: Password Expiration Notice</h2>
  <p>Dear Employee, your network password will expire in 24 hours.</p>
  <p>Please click the link below to maintain your access:</p>
  <a href="http://login.c0rp-update.local/reset">https://login.corp.local/reset</a>
  <p>Thank you,<br>IT Service Desk</p>
</body>
</html>
EOF
chmod 644 /opt/email_investigation/urgent_update.eml
echo "T1566 Setup Complete."