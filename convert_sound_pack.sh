#! /bin/bash

find $1 -name "*.mp3" -type f -exec bash convert_file.sh {} \;
bash ./gen_sound_json.sh $1
#TODO: prompt or argument for removing
find $1 -name "*.mp3" -type f -exec rm {} \;
