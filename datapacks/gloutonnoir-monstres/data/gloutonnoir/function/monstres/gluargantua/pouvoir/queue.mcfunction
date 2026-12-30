# Gluargantua. Sa queue balaie tout autour d'elle : il faut reculer, ou sauter.
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=1.5..6.4,tag=!gloutonnoir.monstres.avale] if predicate moteur:au_sol run function moteur:frapper {degats:2.4,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 1.6 0.4
execute rotated ~0 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~30 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~60 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~90 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~120 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~150 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~180 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~210 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~240 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~270 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~300 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
execute rotated ~330 0 run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.4 ^5 .5 .3 .5 0.1 6 normal @a[distance=..64]
