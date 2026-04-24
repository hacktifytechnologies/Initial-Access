# Solution Walkthrough: T1566 (Phishing)

### Step 1: Email Header Analysis
Phishing emails rely on deception. By analyzing the raw `.eml` file, you can bypass the email client's UI to see the actual headers. Read the file.
`cat /opt/email_investigation/urgent_update.eml`
Compare the `From:` header against the `Return-Path:` header. While the email *displays* as coming from `it-support@corp.local`, the actual sender server is `admin@c0rp-update.local` (notice the zero instead of an 'o').

### Step 2: Link Analysis
Inspect the HTML body. Attackers mask malicious URLs by changing the anchor tag text.
The text displayed to the user is `https://login.corp.local/reset`.
However, the `href` attribute (where the user is actually sent) points to the typosquatted credential harvesting domain: `http://login.c0rp-update.local/reset`.

### Step 3: Flag Retrieval
The flag is embedded inside an HTML comment located directly above the malicious link.