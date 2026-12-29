#!/bin/bash

# Get the currently logged-in user
username=$(/usr/bin/stat -f "%Su" /dev/console)

# Prompt user for their password via GUI
userPassword=$(osascript <<EOT
tell application "System Events"
    text returned of (display dialog "To remove the profile, please enter your Mac login password:" default answer "" with hidden answer buttons {"OK"} default button 1)
end tell
EOT
)

# Profile identifier to remove
profileIdentifier="com.yourCompany.profileName"

# Remove the profile using credentials
/usr/bin/profiles remove -identifier "$profileIdentifier" -user "$username" -password "$userPassword"
