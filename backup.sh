#!/bin/bash

<<help
This shell script helps to take periodic backups
help

src=$1
dest=$2

timestamp=$(date '+%Y-%m-%d-%H-%M')

zip -r "$dest/backup-$timestamp.zip" $src

aws s3 sync $dest s3://new-backups15

echo "Backup completed and uploaded to S3"

