#!/bin/bash

#The HARD WAY BECAUSE YOU CHOOSE THE WAY OF PAIN
#Create the agent with the label
defaults write /Library/LaunchAgents/com.jamfdemo4.plist Label com.jamfdemo4

#add the ProgramArgumentsvalue
defaults write /Library/LaunchAgents/com.jamfdemo4.plist ProgramArguments -array "/bin/sh" "/Users/Shared/UpdateManagement.sh"

#Set start inveral 
defaults write /Library/LaunchAgents/com.jamfdemo4.plist StartInterval 1200

#Set to run at load
defaults write /Library/LaunchAgents/com.jamfdemo4.plist RunAtLoad -boolean true

#Convert to XML (Uneeded really)
plutil -convert xml1 /Library/LaunchAgents/com.jamfdemo4.plist

#change permissions
chmod 644 /Library/LaunchAgents/com.jamfdemo4.plist 

#Change ownership
chown root:wheel /Library/LaunchAgents/com.jamfdemo4.plist 

#Load into memory
sudo launchctl bootstrap system /Library/LaunchAgents/com.jamfdemo4.plist



