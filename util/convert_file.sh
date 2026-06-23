#! /bin/bash

newfile_dir=$(echo $1 | sed -E 's/(.*\/).*/\1/g')
newfile_name=$(echo $1 | sed -E 's/.*\/(.*)/\1/g')

newfile="$newfile_dir"$(echo $newfile_name | sed 's/.mp3$//g' | sed -E 's/[^A-Za-z0-9/]/_/g' | sed -E 's/_+/_/g' | sed -E 's/_+$//g' | tr '[:upper:]' '[:lower:]')
#echo "DIR: $newfile_dir"
#echo "NAME: $newfile_name"
#echo "NEW: $newfile"
ffmpeg -i "$1" -vn -acodec libvorbis "$newfile"".ogg"
