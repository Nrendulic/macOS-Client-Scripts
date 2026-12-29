#!/bin/bash

# Enable Wi-Fi debugging logs
sudo /usr/libexec/airportd debug +AllUserland +AllDriver +AllVendor

# Output the current Wi-Fi status to the log file for verification
echo "Wi-Fi debug logging enabled. Current Wi-Fi status:" >> ~/wifi_debug_log.txt
/usr/sbin/system_profiler SPNetworkDataType | grep "Wi-Fi" >> ~/wifi_debug_log.txt

# To capture ongoing Wi-Fi logs, use the `log` command
# Log Wi-Fi activity to a file
echo "Capturing Wi-Fi logs to ~/wifi_debug_log.txt..."
log stream --predicate 'subsystem == "com.apple.airport"' --info >> ~/wifi_debug_log.txt &

echo "Wi-Fi debug logging is now running. Logs are being saved to ~/wifi_debug_log.txt."
