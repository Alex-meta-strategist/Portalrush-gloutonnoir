# La boule éclate. Elle ne blesse ni les joueurs ni les villageois.
execute store result score #tir gloutonnoir.armes.var run data get entity @s Owner[0]
execute as @a if score @s gloutonnoir.armes.lanceur = #tir gloutonnoir.armes.var run tag @s add gloutonnoir.armes.porteur
execute positioned ~ ~-1 ~ as @e[type=!#gloutonnoir:armes/intouchables,distance=..3] run damage @s 13 minecraft:thrown by @p[tag=gloutonnoir.armes.porteur]
execute positioned ~ ~-1 ~ run effect give @e[type=#gloutonnoir:armes/ennemis,distance=..3.4] minecraft:slowness 4 3 true
tag @a remove gloutonnoir.armes.porteur
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~ ~ .8 .5 .8 0.2 60 normal @a[distance=..64]
playsound minecraft:entity.slime.squish player @a[distance=..48] ~ ~ ~ 1.6 0.8
kill @s
