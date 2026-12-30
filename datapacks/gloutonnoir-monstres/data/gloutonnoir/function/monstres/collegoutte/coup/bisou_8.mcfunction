# Collegoutte. Action « bisou », tick 8.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^1.3 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:1.4,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.slime.attack hostile @a[distance=..48] ~ ~ ~ 1 1.1
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.5 ^1.4 .3 .3 .3 0.1 14 normal @a[distance=..64]
