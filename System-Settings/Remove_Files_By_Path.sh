#!/bin/bash

# Jamf Pro Script Parameters
# Parameter 4 - File Path 1
# Parameter 5 - File Path 2 (optional)
# Parameter 6 - File Path 3 (optional)

filePath1="$4"
filePath2="$5"
filePath3="$6"

# Function to remove a file or directory
removeFile() {
    local filePath="$1"
    if [[ -e "$filePath" ]]; then
        echo "Removing file: $filePath"
        rm -rf "$filePath"
        if [[ $? -eq 0 ]]; then
            echo "Successfully removed: $filePath"
        else
            echo "Failed to remove: $filePath"
        fi
    else
        echo "File does not exist: $filePath"
    fi
}

# Process file paths
if [[ -n "$filePath1" ]]; then
    removeFile "$filePath1"
fi

if [[ -n "$filePath2" ]]; then
    removeFile "$filePath2"
fi

if [[ -n "$filePath3" ]]; then
    removeFile "$filePath3"
fi

echo "File cleanup complete."
exit 0
