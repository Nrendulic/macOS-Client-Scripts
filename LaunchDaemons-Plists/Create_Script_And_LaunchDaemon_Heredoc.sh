#!/bin/bash
#DONT FORGET TO BACKSLAH VARILABE Example \$(command substition)

############Variables###################
daemonPath="/Library/LaunchDaemons/com.jamfdemo15.plist"
scriptPath="/Users/Shared/UpdateManagement.sh"

############Here Doc to Create a script###################
cat "$scriptPath" << BRB
#!/bin/bash
sudo jamf manage
date >> /Users/Shared/managementTime.txt
BRB

############Unload the Daemon###############
/bin/chmod 644 "$scriptPath"
/usr/sbin/chown root:wheel "$scriptPath"

if [[ -f "$daemonPath" ]]; then
	sudo launchctl bootout system "$daemonPath"
	rm -f "$daemonPath"
fi

############Create the Daemon###################

cat > "$daemonPath" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>Label</key>
<string>com.jamfdemo15</string>
<key>ProgramArguments</key>
<array>
<string>/bin/sh</string>
<string>/Users/Shared/UpdateManagement.sh</string>
</array>
<key>RunAtLoad</key>
<true/>
<key>StartInterval</key>
<integer>1800</integer>
</dict>
</plist>
EOF

############Change the Daemon Permissions###################
/bin/chmod 644 "$daemonPath"
/usr/sbin/chown root:wheel "$daemonPath"


############Load the Daemons###################
sudo /bin/launchctl bootstrap system "$daemonPath"