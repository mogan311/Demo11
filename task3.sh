#! /bin/bash
read -p "Enter the fol name which is already exists: " fol
if [ ! -d "$fol" ]
then
	echo "The fol is not present"
fi
dir=$( dirname "$fol1" )
fol1="$dir/backup_$( date +%d-%m-%Y )"
mkdir "$fol1"
cp -r "$fol"/* "$fol1"
echo "The backup done successfully"
