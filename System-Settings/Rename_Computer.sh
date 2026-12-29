#!/bin/bash
 
userName=$(/bin/ls -la /dev/console | /usr/bin/cut -d " " -f 4)
macModel=$(/usr/sbin/sysctl -n hw.model)
serial1=`ioreg -l | awk '/IOPlatformSerialNumber/ { print $4;}'`
serial=`sed -e 's/^"//' -e 's/"$//' <<<"$serial1"`
 
#  Need to define the non MacBooks options
if [[ "$macModel" =~ BookAir ]]; then
    setModel='!!MBA'
  elif [[ "$macModel" =~ BookPro ]]; then
    setModel='!!MBP'
  elif [[ "$macModel" =~ Book ]]; then
    setModel='!!MB'
else
    setModel='!!DS'
fi
 
computerName="$setModel-$userName-$serial"
 
# Set the ComputerName, HostName and LocalHostName
/usr/sbin/scutil --set ComputerName "$computerName"
/usr/sbin/scutil --set HostName "$computerName"
/usr/sbin/scutil --set LocalHostName "$computerName"
 
# Set the computer name in Jamf to reflect what is set locally on the computer
/usr/local/bin/jamf setComputerName -name $computerName
/usr/local/bin/jamf recon
 
exit 0
