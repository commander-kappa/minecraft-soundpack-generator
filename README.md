# Minecraft Soundpack Generator
This is a collection of bash-scripts that allow you to quickly convert music files to the .ogg files used by minecraft and set a ressource pack directory up with the correct configuration
## How-To-Use
1. Download Repository.
2. Run '**create_sound_pack_dir.sh** <SOUNDPACK_NAME>'.
3. Explore the newly created <SOUNDPACK_NAME> directory, insert any .mp3 files as you wish within any subdirectory of <SOUNDPACK_NAME>/**asssets/minecraft/sounds/music/** .
4. Once you finished copying all .mp3 files you wish to insert to your ressource pack, run '**convert_sound_pack.sh** <SOUNDPACK_NAME>'. **_Important_: Your original .mp3 will be removed during the process.**
5. Your ressource pack should be usable now. Copy it to the minecraft ressource pack directory. Don't worry about the _**Incompatible** '(Made for an older version of Minecraft)'_ Warning. Your ressource pack should work anyways.

## Optional
6. For testing purposes you may want to adjust the '"weight": ' Value found in the <SOUNDPACK_NAME>/assets/minecraft/**sounds.json** file. The '"weight": ' Value determines the probability of said music file to be played. '"wegiht": 2' will double the frequency and so on.
7. Edit <SOUNDPACK_NAME>/**pack.mcmeta** if you want to have a custom description. Replace <SOUNDPACK_NAME>/**pack.png** with a custom 128x128 .png image if you want to have a custom ressource pack icon.
8. Enjoy and send Feedback! :D
