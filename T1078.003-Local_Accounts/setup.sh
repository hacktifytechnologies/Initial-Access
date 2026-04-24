#!/bin/bash
# T1078.003 Setup Script (Linux)
# Scenario: A simulated backup of the /etc/passwd file containing a backdoor local account created for persistent initial access.
mkdir -p /var/backups/system_configs
# Create a simulated /etc/passwd with a rogue account possessing a UID of 0
cat << 'EOF' > /var/backups/system_configs/passwd.bak
root:x:0:0:root:/root:/bin/bash
daemon:x:1:1:daemon:/usr/sbin:/usr/sbin/nologin
bin:x:2:2:bin:/bin:/usr/sbin/nologin
sys:x:3:3:sys:/dev:/usr/sbin/nologin
sysadmin_local:x:0:0:flag{rogue_uid0_local_account_1078}:/root:/bin/bash
sshd:x:107:65534::/run/sshd:/usr/sbin/nologin
ubuntu:x:1000:1000:Ubuntu:/home/ubuntu:/bin/bash
EOF
chmod 644 /var/backups/system_configs/passwd.bak
echo "T1078.003 Setup Complete."