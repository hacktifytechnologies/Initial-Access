# T1566.004 Setup Script (Windows)
# Scenario: A simulated transcription of a malicious voicemail (vishing) designed to harvest credentials.
$TranscriptionDir = "C:\Users\Public\Documents\Voicemails"
if (-not (Test-Path $TranscriptionDir)) { New-Item -Path $TranscriptionDir -ItemType Directory -Force | Out-Null }

$VmLog = "$TranscriptionDir\VM_Transcript_IT.txt"
$Content = @"
CALLER ID: Unknown Number (Spoofed: +1-800-555-0199)
TIMESTAMP: 2026-04-24 14:10:00
TRANSCRIPT:
"Hello, this is Michael from the IT Helpdesk. We are detecting unusual login activity on your account. 
To prevent an immediate network lockout, you need to verify your identity. 
Please go to the emergency portal at http://mfa-reset.corp-helpdesk.local and enter your current network password and MFA token. 
If you do not complete this in the next 10 minutes, your account will be suspended. Thank you."
ANALYST NOTE: Verified Vishing Attack. flag{voice_phishing_vishing_1566}
"@
Set-Content -Path $VmLog -Value $Content
Write-Host "T1566.004 Setup Complete."