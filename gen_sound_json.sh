#! /bin/bash

out_string='{'

dirs=$(find $1/assets/minecraft/sounds/music/* -type d | sed -r 's/.*\/assets\/minecraft\/sounds\/music\/([^\/]+)\/?([^\/]+)?\/?([^\/]+)?/\1\/\2\/\3/g' | sed -r 's/[\/]*$//g' | xargs echo)

location_template='"music.$LOCATION$": {
        "category": "music",
        "sounds": [$SOUNDS$]
    },
'

sound_template='{"name": "music/$LOCATION$/$FILENAME$", "stream": true},'

for dir in $dirs
do
  location=$(echo $dir | sed -r 's/[\/]/./g')
  location_entry=$(echo $location_template | sed 's/\$LOCATION\$/'$location'/g')
  #files=$(ls $1/assets/minecraft/sounds/music/$dir | grep -E ".+\.ogg$")
  
  echo "---"
  
  sounds=$''

  echo $(ls $1/assets/minecraft/sounds/music/$dir | grep -E ".+\.ogg$") | while read asdf
  do
    if [[ -z $asdf ]]; then echo "CONTINUE"; continue; fi;
    echo ">$asdf"
    sounds+=$(echo $sound_template | sed 's/\$LOCATION\$/xxx-loc-xxx/g' | sed 's/\$FILENAME\$/xxx-asdf-xxx/g')
  done
  
  echo $sounds
  part1=$(echo $location_entry | sed -r 's/(.+)\$SOUNDS\$(.+)/\1/g')
  part2=$(echo $location_entry | sed -r 's/(.+)\$SOUNDS\$(.+)/\2/g')
  out_string+=$part1$sounds$part2
  #ls $1/assets/minecraft/sounds/music/$dir/*.ogg 2> /dev/null

done


out_string+='}'
echo $out_string

#echo $out_string > $1/assets/minecraft/sounds.json
