#!/bin/bash
# T1200 Setup Script (Linux)
# Scenario: Analyzing a simulated kernel syslog to identify a rogue USB HID device (Rubber Ducky) executing an attack.
mkdir -p /var/log/simulated
cat << 'EOF' > /var/log/simulated/usb_syslog.log
Apr 24 10:15:01 server kernel: [ 1024.123456] usb 1-1: new high-speed USB device number 4 using xhci_hcd
Apr 24 10:15:01 server kernel: [ 1024.234567] usb 1-1: New USB device found, idVendor=046d, idProduct=c31c, bcdDevice= 1.10
Apr 24 10:15:01 server kernel: [ 1024.234567] usb 1-1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Apr 24 10:15:01 server kernel: [ 1024.234567] usb 1-1: Product: USB Keyboard
Apr 24 10:15:01 server kernel: [ 1024.234567] usb 1-1: Manufacturer: Hak5
Apr 24 10:15:01 server kernel: [ 1024.345678] input: Hak5 USB Keyboard as /devices/pci0000:00/0000:00:14.0/usb1/1-1/1-1:1.0/0003:046D:C31C.0004/input/input10
Apr 24 10:15:02 server sudo: sysadmin : TTY=tty1 ; PWD=/home/sysadmin ; USER=root ; COMMAND=/bin/bash -c "echo 'flag{rogue_usb_hid_ducky_1200}' > /tmp/pwned.txt"
EOF
chmod 644 /var/log/simulated/usb_syslog.log
echo "T1200 Setup Complete."