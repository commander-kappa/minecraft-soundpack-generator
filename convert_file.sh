#! /bin/bash

newfile=$(echo $1 | sed 's/.mp3$/.ogg/g' | sed 's/\ /_/g')

ffmpeg -i "$1" -vn -acodec libvorbis "$newfile"
