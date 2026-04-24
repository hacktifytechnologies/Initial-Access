# T1669 Setup Script (Windows)
# Scenario: An exported Windows Wireless profile XML containing a cleartext Wi-Fi password.
$BackupDir = "C:\Users\Public\Downloads\IT_Backups"
if (-not (Test-Path $BackupDir)) { New-Item -Path $BackupDir -ItemType Directory -Force | Out-Null }

$WifiXml = "$BackupDir\Wi-Fi-Corp_Internal.xml"
$Content = @"
<?xml version="1.0"?>
<WLANProfile xmlns="http://www.microsoft.com/networking/WLAN/profile/v1">
	<name>Corp_Internal</name>
	<SSIDConfig>
		<SSID>
			<hex>436F72705F496E7465726E616C</hex>
			<name>Corp_Internal</name>
		</SSID>
	</SSIDConfig>
	<connectionType>ESS</connectionType>
	<MSM>
		<security>
			<authEncryption>
				<authentication>WPA2PSK</authentication>
				<encryption>AES</encryption>
				<useOneX>false</useOneX>
			</authEncryption>
			<sharedKey>
				<keyType>passPhrase</keyType>
				<protected>false</protected>
				<keyMaterial>W!r3l3ssP@ss2026</keyMaterial>
			</sharedKey>
		</security>
	</MSM>
	</WLANProfile>
"@
Set-Content -Path $WifiXml -Value $Content
Write-Host "T1669 Setup Complete."