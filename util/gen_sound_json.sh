#! /bin/bash

out_string='{\n'

dirs=$(find "$1"/assets/minecraft/sounds/music/* -type d | sed -r 's/.*\/assets\/minecraft\/sounds\/music\/([^\/]+)\/?([^\/]+)?\/?([^\/]+)?/\1\/\2\/\3/g' | sed -r 's/[\/]*$//g' | xargs echo)

location_template='"music.$LOCATION$": {\n\t"category": "music",\n\t"sounds": [$SOUNDS$\n\t]\n},\n'
sound_template='\n\t\t{"name": "music/$LOCATION$/$FILENAME$", "stream": true, "weight": 1},'

for dir in $dirs
do
  location=$(echo $dir | sed -r 's/[\/]/./g' | sed -r 's/game\.nether\.(.+)/nether.\1/g')
#  echo "-> "$location
  location_entry=$(echo $location_template | sed 's/\$LOCATION\$/'$location'/g')
 # echo $location_entry  
 # echo "---"$dir"---"

  sounds=""
  ogg_files=$(ls $1/assets/minecraft/sounds/music/$dir | grep -E ".+\.ogg$")
  while read ogg_file
  do
    if [[ -z $ogg_file ]]; then continue; fi;
#    if [[ -z $ogg_file ]]; then #echo "CONTINUE";
#    continue; fi;
#  echo ">$ogg_file"

    escaped_dir=$(echo $dir | sed 's/\//\\\//g')
    ogg_file_name=$(echo $ogg_file | sed -r 's/\.ogg$//g')
    sounds+=$(echo $sound_template | sed 's/\$LOCATION\$/'"$escaped_dir"'/g' | sed 's/\$FILENAME\$/'"$ogg_file_name"'/g')
  
  done <<< "$ogg_files"

#  echo 'END OF OGG'
   if [[ ! -z $sounds ]]; then
    part1=$(echo $location_entry | sed -r 's/(.+)\$SOUNDS\$(.+)/\1/g')
    part2=$(echo $location_entry | sed -r 's/(.+)\$SOUNDS\$(.+)/\2/g') 
    sounds=${sounds%?}; out_string+=$part1$sounds$part2;
  fi

done

out_string=${out_string%???}
out_string+='\n}'

echo -e $out_string > $1/assets/minecraft/sounds.json
