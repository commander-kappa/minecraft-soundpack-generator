#! /bin/bash

game_dirs=('creative' 'end' 'nether' 'nether/crimson_forest' 'nether/nether_wastes' 'nether/soulsand_valley' 'swamp' 'water')

for dir in "${game_dirs[@]}"
do
  mkdir -p $1/assets/minecraft/sounds/music/game/$dir
done
mkdir -p $1/assets/minecraft/sounds/music/menu


cp ./pack.mcmeta.template $1/pack.mcmeta
cp ./pack.png.template $1/pack.png
cp ./sounds.json.template $1/assets/minecraft/sounds.json
