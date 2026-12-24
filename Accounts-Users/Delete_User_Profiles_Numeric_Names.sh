#!/bin/bash
echo "Deleting all user profiles that are numbers only..."
for output in $(dscl . list /Users | grep -E '[0-9]')
do
	folderSize=`du -sh /Users/$output | cut -f1`
	echo " - Deleting $output, $folderSize in total"
	sudo dscl . delete /Users/$output
	sudo rm -rf /Users/$output
done
