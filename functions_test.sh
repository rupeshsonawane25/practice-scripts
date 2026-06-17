#!/bin/bash

<<help
This is an explanation of functions
help

function create_user {

read -p "Enter the username: " username

sudo useradd -m $username

echo "User created successfully"

}

create_user
create_user
