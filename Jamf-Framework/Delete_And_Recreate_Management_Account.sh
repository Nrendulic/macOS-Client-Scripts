#!/bin/bash
#########################################################################################################
#########################################################################################################

#Specify the Custom Trigger defined in the Policy to delete the account.
customTrigger="yourCustomTrigger"

# server connection information
#Enter URL and port if required
jamfUrl="https://yourInstance.jamfcloud.com"

#Enter a local Jamf Pro user here
apiUser="yourApiUser"
apiPassword="yourApiPassword"

serialNumber=$(ioreg -c IOPlatformExpertDevice -d 2 | awk -F\" '/IOPlatformSerialNumber/{print $(NF-1)}')

########################################
######  DO NOT MODIFY BELOW THIS #######
########################################
sudo jamf policy -event $customTrigger

# created base64-encoded credentials
encodedCredentials=$( printf "$apiUser:$apiPassword" | /usr/bin/iconv -t ISO-8859-1 | /usr/bin/base64 -i - )

#echo encodedCredentials: "$encodedCredentials"

# generate an auth token
tokenResponse=$( /usr/bin/curl "$jamfUrl/api/v1/auth/token" \
--silent \
--request POST \
--header "Authorization: Basic $encodedCredentials" )

bearerToken=$( /usr/bin/awk -F \" '/token/{ print $4 }' <<< "$tokenResponse" | /usr/bin/xargs )

#Get computer ID
computerId=$(curl -H "Authorization: Bearer $bearerToken" $jamfUrl/JSSResource/computers/serialnumber/$serialNumber -X GET -H "Accept: text/xml" | xmllint --xpath '/computer/general/id/text()' -)

#Run CURL command that reinstalls management framework 
curl --request POST \
--url $jamfUrl/api/v1/jamf-management-framework/redeploy/$computerId \
--header 'Accept: application/json' \
--header "Authorization: Bearer $bearerToken"

# expire the auth token
/usr/bin/curl "$jamfUrl/uapi/auth/invalidateToken" \
--silent \
--request POST \
--header "Authorization: Bearer $bearerToken"

exit 0