#!/bin/bash

<<help
This is a shell script to create a new user
help

echo "========== User Creation Started =========="

read -p "Enter the username: " username
read -s -p "Enter the password: " password

sudo useradd -m "$username"
echo -e "$password\n$password" | sudo passwd "$username"

echo "========= Creation of user completed ========"
