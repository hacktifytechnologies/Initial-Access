# T1566.003 Setup Script (Windows)
# Scenario: A simulated Microsoft Teams chat export detailing a malware delivery via a third-party guest account.
$ChatDir = "C:\Users\Public\Downloads\Chat_Exports"
if (-not (Test-Path $ChatDir)) { New-Item -Path $ChatDir -ItemType Directory -Force | Out-Null }

$ChatExport = "$ChatDir\Teams_Chat_Log.json"
$Content = @"
[
  {
    "timestamp": "2026-04-24T13:00:01Z",
    "sender": "vendor_support@external-it-partner.com",
    "sender_type": "External Guest",
    "recipient": "hr_manager@corp.local",
    "message": "Hi there! We are rolling out a required update for the HR Payroll portal."
  },
  {
    "timestamp": "2026-04-24T13:02:15Z",
    "sender": "vendor_support@external-it-partner.com",
    "sender_type": "External Guest",
    "recipient": "hr_manager@corp.local",
    "message": "Please download and run this executable to maintain your access.",
    "attachment": "Payroll_Portal_Updater_v2.exe",
    "attachment_hash": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
    "hidden_note": "flag{spearphishing_via_teams_1566}"
  }
]
"@
Set-Content -Path $ChatExport -Value $Content
Write-Host "T1566.003 Setup Complete."