# T1195.003 Setup Script (Windows)
# Scenario: Verifying a downloaded executable against the official vendor hash to prove it was trojanized at the source.
$VendorDir = "C:\Users\Public\Downloads\Vendor_Update"
if (-not (Test-Path $VendorDir)) { New-Item -Path $VendorDir -ItemType Directory -Force | Out-Null }

# 1. Provide the "Official" vendor hash in a text file
$HashFile = "$VendorDir\official_release_hash.txt"
$OfficialHash = "SHA256: 8A9F1B... (Expected Official Clean Hash)"
Set-Content -Path $HashFile -Value $OfficialHash

# 2. Create the Trojanized binary file
$ExeFile = "$VendorDir\enterprise_updater.exe"
Set-Content -Path $ExeFile -Value "Simulated Trojanized Executable Data - Backdoor Injected"

# 3. Create a flag file disguised as an incident response note
$NoteFile = "$VendorDir\IR_Analyst_Note.txt"
$NoteContent = "The hash mismatch confirms the vendor's download server was breached. flag{software_supply_chain_hash_mismatch_1195}"
Set-Content -Path $NoteFile -Value $NoteContent

Write-Host "T1195.003 Setup Complete."