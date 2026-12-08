#!/bin/bash
if [ ! -d "$1" ]; then
	echo "Usage: ./backup.sh foldername "
	exit 1
fi 

today=$(date +%Y-%m-%d)
name=$(basename "$1")
mkdir -p backups
file="backups/${name}_$today.tar.gz"

if tar -czf "$file" "$1"; then
 	echo "Backup created: $file"
else
	echo "Backup failed"
	exit 1
fi


