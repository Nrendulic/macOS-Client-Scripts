#!/bin/bash

#!/bin/bash
#DONT FORGET TO BACKSLAH VARILABE Example \$(command substition)

############Variables###################
daemonPath="/Library/LaunchDaemons/com.jamfdemo16.plist"
scriptPath="/Users/Shared/oscheck.sh"

############Here Doc to Create a script###################
cat > "$scriptPath" << "BRB"
#!/bin/bash

#####Create a file on the computer####
filePath="/Users/Shared/com.current.version.os.plist"
macOSVersion=$( sw_vers -productVersion )
filePath="/Users/Shared/com.current.version.os.plist"
if [[ -f "$filePath" ]];then
	defaults read "$filePath" osVersion
else
	defaults write "$filePath" osVersion "$macOSVersion"
fi

	sleep 5
#####Check to see if file version and current version of the OS are the same########
currentOS=$(defaults read /Users/Shared/com.current.version.os.plist osVersion)

if [[ "$macOSVersion" == "$currentOS" ]];then
	echo "Current and file OS Version are the same."
else
	echo "Current and file OS Version are NOT the same."
	sudo jamf recon
fi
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
<string>com.jamfdemo16</string>
<key>ProgramArguments</key>
<array>
<string>/bin/sh</string>
<string>/Users/Shared/oscheck.sh</string>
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