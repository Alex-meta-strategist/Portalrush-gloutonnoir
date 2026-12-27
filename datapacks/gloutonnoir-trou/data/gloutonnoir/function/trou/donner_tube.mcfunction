# Chaque joueur présent dans le Fond reçoit son tube de lubrifiant.
execute positioned 0.5 28 0.5 as @a[distance=..48,gamemode=!spectator] at @s run function gloutonnoir:trou/recevoir_tube
particle minecraft:totem_of_undying 0.5 30 0.5 .6 1.2 .6 0.4 120 force @a[distance=..96]
