#!/bin/bash

<<help

This is a shell script to find out the user is 
exists or not

help

read -p "Enter the username you wish to check: " username

count=$(cat /etc/passwd | grep $username | wc | awk '{print $1}')

if [ $count == 0 ];
then
	echo "User does not exist"

else
	echo "User exists"

fi
