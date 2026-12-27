scoreboard players add #t gloutonnoir.armes.var 1
execute as @a[scores={gloutonnoir.armes.clic=1..}] at @s run function gloutonnoir:armes/clic
execute if score #tirs gloutonnoir.armes.var >= #t gloutonnoir.armes.var as @e[type=minecraft:snowball,tag=gloutonnoir.armes.tir] at @s run function gloutonnoir:armes/canne/vol
