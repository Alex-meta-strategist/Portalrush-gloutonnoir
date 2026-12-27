# À chaque tick, exécutée par la boule de colle, petite ou grosse.
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~.1 ~ .12 .12 .12 .02 3 force @a[distance=..64]
particle minecraft:falling_water ~ ~ ~ .12 .1 .12 0 1 force @a[distance=..64]
execute positioned ~ ~-1 ~ if entity @e[type=#moteur:cibles,tag=moteur.proie,distance=..1.6] run return run function gloutonnoir:monstres/crachecolle/pouvoir/crachat_impact
execute store result score #fin moteur.var run data get entity @s Item.components."minecraft:custom_data".lance_a
scoreboard players add #fin moteur.var 60
execute if score #fin moteur.var <= #t moteur.var run kill @s
