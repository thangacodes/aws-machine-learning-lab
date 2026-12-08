#!/bin/bash
echo "Getting to know the assigned public ip from aws to the Jupyter notebook instance by using curl command"
IP=$(curl -4 -s https://checkip.amazonaws.com)
echo "{\"public_ip\":\"$IP\"}"
