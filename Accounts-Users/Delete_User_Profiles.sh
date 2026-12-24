#!/bin/bash
echo "Deleting all user profiles that are not administrator, Guest, or Shared..."
for output in $(ls /Users | grep -Ev 'administrator|Guest|Shared')
do
	folderSize=`du -sh /Users/$output | cut -f1`
	echo " - Deleting $output, $folderSize in total"
	sudo dscl . delete /Users/$output
	sudo rm -rf /Users/$output
done
