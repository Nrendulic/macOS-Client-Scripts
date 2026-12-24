currentUser=$(/bin/ls -la /dev/console | /usr/bin/cut -d ' ' -f 4)
su -l $currentUser -c

Example 1:

#!/bin/bash

currentUser=$(/bin/ls -la /dev/console | /usr/bin/cut -d ' ' -f 4)
su -l $currentUser -c "defaults write com.apple.TextInputMenu visible -bool true"



Example 2: 

#!/bin/bash

# Get the currently logged-in user
loggedInUser=$(scutil <<< "show State:/Users/ConsoleUser" | awk '/Name :/ && ! /loginwindow/ { print $3 }')

# Run policies associated with the username of the currently logged in user
/usr/local/bin/jamf policy -username $loggedInUser

exit 0