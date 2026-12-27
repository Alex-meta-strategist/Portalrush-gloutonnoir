# Digérouille. Action « swing », tick 14.
tag @s add moteur.frappeur
execute positioned ^ ^1.1 ^1.7 as @e[type=#moteur:cibles,distance=..2.5] run damage @s 8 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.strong hostile @a[distance=..48] ~ ~ ~ 1 0.8
particle minecraft:sweep_attack ^ ^1.1 ^1.9 .9 .2 .5 0 4 normal @a[distance=..64]
