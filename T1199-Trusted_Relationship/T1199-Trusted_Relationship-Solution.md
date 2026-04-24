# Solution Walkthrough: T1199 (Trusted Relationship)

### Step 1: Reconnaissance
Attackers frequently compromise a smaller, less secure third-party vendor (like a managed IT provider) and use the vendor's trusted access to breach the primary target network. In Linux environments, this access is often facilitated via SSH keys. Search user directories for `.ssh` configurations.

### Step 2: Identification
You will discover a user account named `vendor_support`. Examine the authorized keys for this account.
`cat /home/vendor_support/.ssh/authorized_keys`

### Step 3: Analysis
The output reveals a public SSH key explicitly mapped to `admin@vendor-managed-services.local`. If this vendor experiences a breach, the attackers automatically gain initial access to your infrastructure via this trusted key. The challenge flag is appended as a comment at the end of the key string.