# Le joueur avalé est digéré un peu, deux fois par seconde.
damage @s 3 minecraft:magic
title @s actionbar {text:"Tu es en train d'être digéré...",color:"dark_aqua"}
playsound minecraft:entity.slime.squish hostile @a[distance=..32] ~ ~ ~ 1.2 0.6
particle minecraft:bubble_pop ~ ~1 ~ .4 .5 .4 0.02 12 force @a[distance=..48]
