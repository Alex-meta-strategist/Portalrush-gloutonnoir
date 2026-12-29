# Gluargantua. Action « plat_ventre », tick 26.
tag @s add moteur.frappeur
execute positioned ^ ^.8 ^3.6 as @e[type=#moteur:cibles,distance=..3.2] run function moteur:frapper {degats:4,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 1.4 0.7
playsound minecraft:entity.slime.squish hostile @a[distance=..48] ~ ~ ~ 2 0.4
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.2 ^3.6 1.6 .2 1.6 0.3 110 normal @a[distance=..64]
function gloutonnoir:monstres/gluargantua/pouvoir/onde_1
