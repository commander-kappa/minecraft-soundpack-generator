#! /bin/bash
find $1 -name "*.mp3" -type f -exec bash ./util/convert_file.sh {} \;
bash ./util/gen_sound_json.sh $1
if [ ! "$2" == "--no_remove_mp3" ]; then
  find $1 -name "*.mp3" -type f -exec rm {} \;
fi
