# Exécutée à la position de la cible frappée.
effect give @n[tag=gloutonnoir.armes.source,distance=..3] minecraft:slowness 2 4 true
execute as @e[type=#gloutonnoir:armes/ennemis,tag=!gloutonnoir.armes.source,distance=..7] at @s run function gloutonnoir:armes/pouvoir/grande_ventouse/tirer
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~1 ~ 1.4 .5 1.4 0.05 50 normal @a[distance=..64]
playsound minecraft:entity.slime.squish player @a[distance=..48] ~ ~ ~ 1.8 0.5
playsound minecraft:item.bottle.fill player @a[distance=..48] ~ ~ ~ 1.6 0.4
