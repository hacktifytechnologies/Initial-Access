# T1091 Setup Script (Windows)
# Scenario: A simulated USB drive directory containing a malicious .LNK file masquerading as a text document.
$UsbDir = "C:\Users\Public\Simulated_USB_Drive"
if (-not (Test-Path $UsbDir)) { New-Item -Path $UsbDir -ItemType Directory -Force | Out-Null }

# Create a malicious shortcut (.LNK)
$WshShell = New-Object -comObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut("$UsbDir\Confidential_Salaries.txt.lnk")
$Shortcut.TargetPath = "cmd.exe"
$Shortcut.Arguments = "/c echo flag{removable_media_lnk_1091} > C:\Users\Public\pwned.txt & notepad.exe"
$Shortcut.IconLocation = "notepad.exe, 0"
$Shortcut.Description = "Confidential Salary Data"
$Shortcut.Save()

Write-Host "T1091 Setup Complete."