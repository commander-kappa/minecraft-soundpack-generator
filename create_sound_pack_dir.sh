#game_dirs=('creative' 'end' 'nether' 'nether/crimson_forest' 'nether/nether_wastes' 'nether/soulsand_valley' 'swamp' 'water')
game_dirs=('creative' 'credits' 'dragon' 'end' 'nether/basalt_deltas' 'nether/crimson_forest' 'nether/nether_wastes' 'nether/soul_sand_valley' 'nether/warped_forest' 'overworld/badlands' 'overworld/bamboo_jungle' 'overworld/cherry_grove' 'overworld/deep_dark' 'overworld/desert' 'overworld/dripstone_caves' 'overworld/flower_forest' 'overworld/forest' 'overworld/frozen_peaks' 'overworld/grove' 'overworld/jagged_peaks' 'overworld/jungle' 'overworld/lush_caves' 'overworld/meadow' 'overworld/old_growth_taiga' 'overworld/snowy_slopes' 'overworld/sparse_jungle' 'overworld/stony_peaks' 'overworld/swamp' 'under_water')

for dir in "${game_dirs[@]}"
do
  mkdir -p $1/assets/minecraft/sounds/music/game/$dir
done
mkdir -p $1/assets/minecraft/sounds/music/menu

cp ./template/pack.mcmeta $1/pack.mcmeta
cp ./template/pack.png $1/pack.png
