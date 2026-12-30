# Pose une Collegoutte sur le sol le plus proche d'ici, sauf si le plafond est atteint.
scoreboard players set #r moteur.var 0
execute as @e[type=minecraft:item_display,tag=gloutonnoir.monstres.renfort,scores={moteur.mort=0},distance=..80] run scoreboard players add #r moteur.var 1
execute if score #r moteur.var >= #cap moteur.var run return 0
execute if block ~ ~ ~ #moteur:traversable if block ~ ~1 ~ #moteur:traversable unless block ~ ~-1 ~ #moteur:traversable run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort
execute if block ~ ~1 ~ #moteur:traversable if block ~ ~2 ~ #moteur:traversable unless block ~ ~ ~ #moteur:traversable positioned ~ ~1 ~ run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort
execute if block ~ ~-1 ~ #moteur:traversable if block ~ ~ ~ #moteur:traversable unless block ~ ~-2 ~ #moteur:traversable positioned ~ ~-1 ~ run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort
# aucune place libre : elle sort sous les pieds du chef
execute at @s run function gloutonnoir:monstres/gluargantua/pouvoir/renfort
