# T1189 Setup Script (Windows)
# Scenario: A simulated web proxy log (CSV) capturing a user's redirect to an exploit kit landing page.
$LogDir = "C:\Users\Public\Downloads\ProxyLogs"
if (-not (Test-Path $LogDir)) { New-Item -Path $LogDir -ItemType Directory -Force | Out-Null }
$LogFile = "$LogDir\web_traffic_export.csv"
$Content = @"
Timestamp,SourceIP,DestinationURL,HTTP_Status,UserAgent
2026-04-24 10:01:12,192.168.1.15,http://news.local.corp/today,200,Mozilla/5.0 (Windows NT 10.0)
2026-04-24 10:02:45,192.168.1.15,http://news.local.corp/sports,200,Mozilla/5.0 (Windows NT 10.0)
2026-04-24 10:03:10,192.168.1.15,http://malicious-ad-network.com/banner.js,200,Mozilla/5.0 (Windows NT 10.0)
2026-04-24 10:03:12,192.168.1.15,http://exploit-kit-landing.xyz/payload?id=flag{drive_by_exploit_kit_1189},200,Mozilla/5.0 (Windows NT 10.0)
2026-04-24 10:03:15,192.168.1.15,http://news.local.corp/weather,200,Mozilla/5.0 (Windows NT 10.0)
"@
Set-Content -Path $LogFile -Value $Content
Write-Host "T1189 Setup Complete."