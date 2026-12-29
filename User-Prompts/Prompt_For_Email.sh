#!/bin/bash

email=$(osascript << EndOfTextPrompt
text returned of(display dialog "What is your Email Address" default answer "username@yourDomain.com" buttons {"Submit"} default button 1)
EndOfTextPrompt
)

sudo jamf recon -email "$email"