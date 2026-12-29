# Crachecolle. Action « claque », tick 11.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^2 as @e[type=#moteur:cibles,distance=..2.3] run function moteur:frapper {degats:1.3,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:block.chest.close hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
playsound minecraft:entity.slime.attack hostile @a[distance=..48] ~ ~ ~ 1 0.7
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.7 ^2 .5 .3 .5 0.15 20 normal @a[distance=..64]
