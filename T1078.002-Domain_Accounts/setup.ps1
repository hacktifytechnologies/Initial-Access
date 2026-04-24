# T1078.002 Setup Script (Windows)
# Scenario: A simulated BloodHound JSON extract revealing an overly permissive domain service account.
$DataDir = "C:\Users\Public\Desktop\AD_Assessment"
if (-not (Test-Path $DataDir)) { New-Item -Path $DataDir -ItemType Directory -Force | Out-Null }

$BloodHoundDump = "$DataDir\bloodhound_extract.json"
$Content = @"
{
  "data": [
    {
      "Name": "SVC_SQL_BACKUP@CORP.LOCAL",
      "Properties": {
        "domain": "CORP.LOCAL",
        "description": "Legacy backup service. Password never expires."
      },
      "Aces": [
        {
          "PrincipalSID": "S-1-5-21-12345-54321",
          "PrincipalType": "Group",
          "RightName": "AdminTo",
          "IsInherited": false
        }
      ],
      "AdminTo": ["DC01.CORP.LOCAL", "DC02.CORP.LOCAL"],
      "Notes": "flag{domain_account_compromised_1078}"
    }
  ],
  "meta": { "type": "users" }
}
"@
Set-Content -Path $BloodHoundDump -Value $Content
Write-Host "T1078.002 Setup Complete."