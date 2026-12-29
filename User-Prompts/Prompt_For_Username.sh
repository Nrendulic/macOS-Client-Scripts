#!/bin/bash

username=$(osascript << EndOfTextPrompt
text returned of (display dialog "What is your Username" default answer "username@yourDomain.com" buttons {"Submit"} default button 1)
EndOfTextPrompt
)

sudo jamf recon -username "$username"