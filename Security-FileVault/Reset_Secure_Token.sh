#!/bin/bash

# Prompt for user username
read -p "Enter user username: " username

# Prompt for user password
read -s -p "Enter user password: " password
echo

# Prompt for admin username
read -p "Enter admin username: " adminUser

# Prompt for admin password
read -s -p "Enter admin password: " adminPassword
echo

# Check if your account has securetoken enabled, (it probably does)
# Disable it then reenable it.
sysadminctl -secureTokenStatus "$username"

# Disable Secure Token
sysadminctl -secureTokenOff "$username" -password "$password" -adminUser "$adminUser" -adminPassword "$adminPassword"
if [ $? -ne 0 ]; then
    echo "Failed to disable Secure Token."
    exit 1
fi

# Re-enable Secure Token
sysadminctl -secureTokenOn "$username" -password "$password" -adminUser "$adminUser" -adminPassword "$adminPassword"
if [ $? -ne 0 ]; then
    echo "Failed to enable Secure Token."
    exit 1
fi

# Update Preboot
diskutil apfs updatePreboot /

# Check Secure Token status again
sysadminctl -secureTokenStatus "$username"

exit 0  # Success
