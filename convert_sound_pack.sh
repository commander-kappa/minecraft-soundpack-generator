#! /bin/bash
#array=()

find $1 -name "*.mp3" -type f -exec bash convert_file.sh {} \;

#mapfile -d $'\0' array < <(find $1 -name "*.mp3" -print0)

#echo $array[*]
