1. Which Windows file extension is most commonly abused to create deceptive shortcuts for removable media payloads? (MCQ)
A) .vbs
B) .bat
C) .lnk
D) .exe
**Answer:** C

2. What benign application icon was the malicious shortcut configured to display to trick the victim? (MCQ)
A) Excel
B) Word
C) PDF Reader
D) Notepad
**Answer:** D

3. What actual Windows binary does the shortcut invoke as its primary `TargetPath` to execute the malicious payload? (MCQ)
A) powershell.exe
B) cmd.exe
C) wscript.exe
D) explorer.exe
**Answer:** B

4. What is the deceptive file name assigned to the shortcut (excluding the hidden `.lnk` extension)? (Fill in the blank)
**Answer:** Confidential_Salaries.txt

5. Please submit the exact flag found in the shortcut's execution arguments: _______________ (Fill in the blank)
**Answer:** flag{removable_media_lnk_1091}