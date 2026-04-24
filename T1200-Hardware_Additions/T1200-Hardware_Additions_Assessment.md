1. Which command or log file natively shows kernel-level hardware initialization messages, such as USB devices being plugged into a Linux system? (MCQ)
A) /var/log/auth.log
B) dmesg
C) netstat
D) lsusb
**Answer:** B

2. What class of peripheral device did the malicious USB hardware masquerade as to bypass security and interact with the system? (MCQ)
A) Mass Storage Device
B) Network Adapter
C) USB Keyboard (HID)
D) Webcam
**Answer:** C

3. Which specific hardware manufacturer, famous for penetration testing gear, was identified in the logs? (MCQ)
A) Logitech
B) Microsoft
C) Hak5
D) Razer
**Answer:** C

4. What file path was the payload attempting to write the output to after successfully injecting the `sudo` command? (Fill in the blank)
**Answer:** /tmp/pwned.txt

5. Please submit the exact flag injected by the rogue hardware: _______________ (Fill in the blank)
**Answer:** flag{rogue_usb_hid_ducky_1200}