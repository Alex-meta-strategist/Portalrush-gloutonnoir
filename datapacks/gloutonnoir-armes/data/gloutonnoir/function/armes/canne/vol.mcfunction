# À chaque tick, exécutée par la boule de colle.
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~.1 ~ .1 .1 .1 .02 3 force @a[distance=..64]
execute positioned ~ ~-1 ~ if entity @e[type=!#gloutonnoir:armes/intouchables,distance=..1.9] run return run function gloutonnoir:armes/canne/impact
execute positioned ~ ~-1 ~ if entity @e[type=minecraft:ravager,distance=..2.6] run return run function gloutonnoir:armes/canne/impact
execute store result score #fin gloutonnoir.armes.var run data get entity @s Item.components."minecraft:custom_data".lance_a
scoreboard players add #fin gloutonnoir.armes.var 40
execute if score #fin gloutonnoir.armes.var <= #t gloutonnoir.armes.var run kill @s
