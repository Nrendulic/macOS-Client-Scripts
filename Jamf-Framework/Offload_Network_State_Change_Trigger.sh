#!/bin/bash
####################################################################################################
#
# THIS SCRIPT IS NOT AN OFFICIAL PRODUCT OF JAMF SOFTWARE
# AS SUCH IT IS PROVIDED WITHOUT WARRANTY OR SUPPORT
#
# BY USING THIS SCRIPT, YOU AGREE THAT JAMF SOFTWARE
# IS UNDER NO OBLIGATION TO SUPPORT, DEBUG, OR OTHERWISE
# MAINTAIN THIS SCRIPT
#
####################################################################################################
# Thursday Oct 12, 2023
# POC for Client Side Network State Change to run a local script every time /Library/Preferences/SystemConfiguration is edited
####################################################################################################

scriptPath="/usr/local/bin/touchTheDate.sh"

/bin/cat > "$scriptPath" <<EOF
#!/bin/bash

theDate=\$(date '+%m_%d_%Y-%H_%M_%S')
touch /Users/Shared/\$theDate
EOF

/bin/chmod +x "$scriptPath"


outputPlist="/Library/LaunchDaemons/test.acmesoft.networkchange.plist"

/bin/cat > "$outputPlist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>Label</key>
	<string>test.acmesoft.networkchange</string>
	<key>ProgramArguments</key>
	<array>
		<string>/usr/local/bin/touchTheDate.sh</string>
	</array>
	<key>WatchPaths</key>
	<array>
		<string>/Library/Preferences/SystemConfiguration</string>
	</array>
	<key>RunAtLoad</key>
	<true/>
	<key>UserName</key>
	<string>root</string>
</dict>
</plist>
EOF
/usr/sbin/chown -R root:wheel "$outputPlist"
/bin/launchctl bootstrap system "$outputPlist"
/bin/launchctl start "$outputPlist"
exit 0