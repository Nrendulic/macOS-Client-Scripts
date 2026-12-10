#!/bin/bash
echo "Deleting all user profiles that are not administrator, Guest, or Shared..."
for OUTPUT in $(ls /Users | grep -Ev 'administrator|Guest|Shared')
do
	FOLDER_SIZE=`du -sh /Users/$OUTPUT | cut -f1`
	echo " - Deleting $OUTPUT, $FOLDER_SIZE in total"
	sudo dscl . delete /Users/$OUTPUT
	sudo rm -rf /Users/$OUTPUT
done
