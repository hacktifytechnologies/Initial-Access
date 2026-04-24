# T1195.002 Setup Script (Windows)
# Scenario: A simulated firmware binary dump containing an implanted backdoor IP.
$FirmwareDir = "C:\Users\Public\Downloads\Router_Firmware"
if (-not (Test-Path $FirmwareDir)) { New-Item -Path $FirmwareDir -ItemType Directory -Force | Out-Null }

$FirmwareBin = "$FirmwareDir\router_update_v4.bin"
# Create a dummy file mixed with random data to simulate a binary, embedding a cleartext C2 string
$DummyData = [byte[]](1..200 | ForEach-Object { Get-Random -Minimum 0 -Maximum 255 })
[IO.File]::WriteAllBytes($FirmwareBin, $DummyData)

$BackdoorString = "`nINIT_ROUTINE_OK`nCHECK_SIG_PASS`nBACKDOOR_C2: 198.51.100.77:443`nflag{hardware_firmware_implant_1195}`nEOF"
Add-Content -Path $FirmwareBin -Value $BackdoorString -Encoding Ascii

Write-Host "T1195.002 Setup Complete."