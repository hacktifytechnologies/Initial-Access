# Solution Walkthrough: T1669 (Wi-Fi Networks)

### Step 1: Reconnaissance
Adversaries in physical proximity can gain initial access by targeting corporate Wi-Fi networks. Sometimes, IT administrators export Wi-Fi profiles to deploy them to other machines, inadvertently saving the password in cleartext.
Navigate to the `C:\Users\Public\Downloads\IT_Backups` directory and inspect the files.

### Step 2: Extraction
Read the contents of the exported XML profile.
`Get-Content C:\Users\Public\Downloads\IT_Backups\Wi-Fi-Corp_Internal.xml`

### Step 3: Analysis
Analyze the XML structure. Under the `<security>` and `<sharedKey>` nodes, observe that the `<protected>` tag is set to `false`, meaning the password in the `<keyMaterial>` tag is stored in cleartext. This gives an attacker the WPA2 PSK required to connect to the internal network from the parking lot. The flag is located in an XML comment at the bottom.