#!/bin/bash

# Get the currently logged-in user
loggedInUser=$(/usr/bin/stat -f "%Su" /dev/console)

# Profile identifier to remove (must match profileIdentifier, not name)
profileIdentifier="com.yourCompany.profileName"

# Log
echo "Logged-in user: $loggedInUser"
echo "Attempting to remove profile: $profileIdentifier"

# Try to remove the profile as the user
sudo -u "$loggedInUser" /usr/bin/profiles -R -p "$profileIdentifier"

# Check result
if [ $? -eq 0 ]; then
    echo "Profile $profileIdentifier removed successfully."
else
    echo "Failed to remove profile $profileIdentifier. It may not exist or may be installed at the system level."
fi

exit 0
