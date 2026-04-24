# Solution Walkthrough: T1091 (Replication Through Removable Media)

### Step 1: Reconnaissance
Malware often spreads via USB drives by hiding the actual payload inside a shortcut file (`.LNK`) that looks like a standard document. Navigate to the simulated USB directory.
`Get-ChildItem C:\Users\Public\Simulated_USB_Drive`

### Step 2: Identification
You will see a file named `Confidential_Salaries.txt.lnk`. By default, Windows hides the `.lnk` extension, so to a victim, it looks exactly like a text file, complete with the Notepad icon.

### Step 3: Analysis
Do not execute the file. Instead, interrogate the COM object properties of the shortcut to see what it is actually configured to run.
Open PowerShell and read the target path and arguments:
`$WshShell = New-Object -ComObject WScript.Shell`
`$Lnk = $WshShell.CreateShortcut("C:\Users\Public\Simulated_USB_Drive\Confidential_Salaries.txt.lnk")`
`$Lnk.TargetPath`
`$Lnk.Arguments`

### Step 4: Extraction
The `$Lnk.Arguments` property reveals that the shortcut actually executes `cmd.exe` to drop a flag into `C:\Users\Public\pwned.txt` before opening a decoy instance of notepad.