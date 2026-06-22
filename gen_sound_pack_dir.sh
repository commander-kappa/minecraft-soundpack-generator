#! /bin/bash
#TODO: Add all missing dirs
game_dirs=('creative' 'end' 'nether' 'nether/crimson_forest' 'nether/nether_wastes' 'nether/soulsand_valley' 'swamp' 'water')

for dir in "${game_dirs[@]}"
do
  mkdir -p $1/assets/minecraft/sounds/music/game/$dir
done
mkdir -p $1/assets/minecraft/sounds/music/menu


cp ./pack.mcmeta.template $1/pack.mcmeta
cp ./pack.png.template $1/pack.png
