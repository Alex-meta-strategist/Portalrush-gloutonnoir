# Gluargantua. Action « morsure », tick 15.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^4 as @e[type=#moteur:cibles,distance=..2.8] run function moteur:frapper {degats:3.8,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
playsound minecraft:entity.slime.attack hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.6 ^4 1 .5 1 0.2 50 normal @a[distance=..64]
