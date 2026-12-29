#!/bin/sh&#13;
topic=$(/System/Library/PrivateFrameworks/ApplePushService.framework/apsctl status | grep -m1 "com.apple.mgmt.External" | awk '{print $NF}')&#13;
echo "&lt;result&gt;$topic&lt;/result&gt;"
