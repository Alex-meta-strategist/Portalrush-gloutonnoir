# Digérouille. Action « attack », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^1.8 as @e[type=#moteur:cibles,distance=..2.1] run function moteur:frapper {degats:1.4,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.strong hostile @a[distance=..48] ~ ~ ~ 1 0.7
particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^1 ^1.9 .3 .4 .3 0.1 12 normal @a[distance=..64]
