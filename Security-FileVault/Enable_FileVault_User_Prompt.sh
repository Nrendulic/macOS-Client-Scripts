#!/bin/bash

# Check if FileVault is active
filevaultStatus=$(fdesetup status | grep "FileVault is Off")

if [[ $filevaultStatus ]]; then
  echo "FileVault is off. Enabling now..."

  # This command will begin enabling FileVault. It will prompt the user for their password.
  # You can also automate this process using the -inputplist option, but that's more complex
  # and typically used in large automated deployments.
  fdesetup enable

else
  echo "FileVault is already enabled."
fi

