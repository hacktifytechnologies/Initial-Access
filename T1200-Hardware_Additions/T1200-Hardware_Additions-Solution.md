# Solution Walkthrough: T1200 (Hardware Additions)

### Step 1: Log Analysis
Adversaries can gain initial access by physically plugging in hardware additions, such as a malicious USB device that mimics a keyboard (e.g., USB Rubber Ducky) to quickly inject keystrokes.
Review the simulated kernel and authentication log.
`cat /var/log/simulated/usb_syslog.log`

### Step 2: Identify the Hardware
Examine the USB device registration logs. Notice that a device identified as a "USB Keyboard" was plugged in. However, the manufacturer is listed as `Hak5`, a well-known vendor of penetration testing hardware like the Rubber Ducky.

### Step 3: Analyze the Payload
Immediately after the hardware was recognized, a `sudo` command was rapidly executed on the local terminal (`TTY=tty1`), confirming a keystroke injection attack. The command executed contains the challenge flag.