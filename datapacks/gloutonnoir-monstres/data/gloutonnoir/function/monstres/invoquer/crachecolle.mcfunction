# Fait apparaître un Crachecolle éveillé, ici.   /function gloutonnoir:monstres/invoquer/crachecolle
function gloutonnoir:monstres/crachecolle/creer
execute store result storage moteur:tmp yaw float 1 run random value -180..180
execute as @e[tag=moteur.monstre,tag=moteur.neuf,distance=..4] run data modify entity @s Rotation[0] set from storage moteur:tmp yaw
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=moteur.neuf,distance=..8] at @s run function gloutonnoir:monstres/crachecolle/init
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=moteur.neuf,distance=..8] at @s run function gloutonnoir:monstres/crachecolle/anim/idle
tag @e[tag=moteur.neuf,distance=..8] remove moteur.neuf
