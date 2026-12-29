#!/bin/bash

*Replace 'com.yourCompany.serviceName' with the actual service label you want to check*
serviceLabel='com.yourCompany.serviceName'

*Check the status of the service*
launchctl list | grep '$serviceLabel'

if [ $? -eq 0 ]; then
    echo 'Service $serviceLabel is running.'
else
    echo 'Service $serviceLabel is not running.'
fi
