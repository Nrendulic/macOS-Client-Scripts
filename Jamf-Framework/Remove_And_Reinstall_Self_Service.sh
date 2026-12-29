#!/bin/bash

# Step 1: Uninstall the Self Service app
echo "Uninstalling Self Service app..."
if [ -d "/Applications/Self Service.app" ]; then
    rm -rf "/Applications/Self Service.app"
    echo "Self Service app removed."
else
    echo "Self Service app not found. Skipping this step."
fi

# Step 2: Delete the com.jamfsoftware.mac folder
echo "Removing com.jamfsoftware.mac folder..."
if [ -d "$HOME/Library/Application Support/com.jamfsoftware.mac" ]; then
    rm -rf "$HOME/Library/Application Support/com.jamfsoftware.mac"
    echo "com.jamfsoftware.mac folder removed."
else
    echo "com.jamfsoftware.mac folder not found. Skipping this step."
fi

# Step 3: Remove Self Service keys from Keychain
echo "Removing Self Service keys from Keychain..."
security delete-keychain Self\ Service 2>/dev/null || echo "No specific Self Service keychain found to delete."

# Step 4: Reinstall Self Service using Jamf policy
echo "Reinstalling Self Service via Jamf..."
sudo jamf policy || echo "Failed to execute Jamf policy. Please check your Jamf configuration."

echo "Self Service reinstallation process completed."
