# Solution Walkthrough: T1189 (Drive-by Compromise)

### Step 1: Log Analysis
In a Drive-by Compromise, a user's web browser is exploited simply by visiting a compromised website (often via malicious advertising or injected iframes). Review the exported proxy logs to track the user's web traffic.
`Import-Csv C:\Users\Public\Downloads\ProxyLogs\web_traffic_export.csv | Format-Table`

### Step 2: Trace the Infection Vector
Analyze the chronological flow of requests. The user was browsing a legitimate site (`news.local.corp`). Suddenly, a request was made to `malicious-ad-network.com` to fetch a JavaScript file. 

### Step 3: Identify the Payload
Immediately after the malicious script was loaded, the browser was redirected without user interaction to an exploit kit landing page (`exploit-kit-landing.xyz`). The payload URL contains the unique identifier which is the challenge flag.