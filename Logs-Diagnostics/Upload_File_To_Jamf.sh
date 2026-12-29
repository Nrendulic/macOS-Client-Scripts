#!/bin/bash

# Jamf Pro server info
jamfUrl="https://yourInstance.jamfcloud.com"
clientId="yourClientId"
clientSecret="yourClientSecret"

# File to upload (modify this path)
filePath="/path/to/your/file.txt"

# Function to get bearer token
getBearerToken() {
    tokenResponse=$(curl -s -X POST "$jamfUrl/api/oauth/token" \
      -H "Content-Type: application/x-www-form-urlencoded" \
      -d "grant_type=client_credentials&clientId=$clientId&clientSecret=$clientSecret")
    echo "$tokenResponse" | /usr/bin/plutil -extract access_token raw -
}

# Get computer's serial number (to identify in Jamf)
serialNumber=$(system_profiler SPHardwareDataType | awk '/Serial Number/{print $4}')

# Get bearer token
bearerToken=$(getBearerToken)

# Upload file (example: as an attachment to the computer record)
if [[ -f "$filePath" ]]; then
    curl -s -X POST "$jamfUrl/api/v1/computers-inventory/serial-number/$serialNumber/attachments" \
    -H "Authorization: Bearer $bearerToken" \
    -F "file=@$filePath" \
    -F "fileName=$(basename $filePath)" \
    -F "fileType=text/plain"
else
    echo "File not found: $filePath"
fi

# Invalidate the token for security
curl -s -X POST "$jamfUrl/api/oauth/invalidate-token" \
  -H "Authorization: Bearer $bearerToken"
