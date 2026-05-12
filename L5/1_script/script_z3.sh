#!/bin/bash
if [ "$#" -ne 2 ]; then
	echo "You need to enter the file name and its new extension"
	exit 1
fi

filename="$1"
exten="${2#.}"

new_name_of_file="${filename%.*}.${exten}"

if [ "$filename" = "$new_name_of_file" ];
	then
		new_name_of_file = "${filename}.${exten}"
fi

	echo "Old name: $filename"
	echo "New name of file: $new_name_of_file"

	mv -- "$filename" "$new_name_of_file"
