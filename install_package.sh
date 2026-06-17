#!/bin/bash

<<help
This is a shell script to install packages that you pass as an aurguments.
help

echo "Installing $1"

sudo apt-get update

sudo apt-get install $1 -y 

echo "Installation completed"

