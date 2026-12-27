# Deux fois par seconde : le lac digère ceux qui s'y attardent.
scoreboard players remove @a[scores={gloutonnoir.trou.suc=1..}] gloutonnoir.trou.suc 1
execute as @a[gamemode=!creative,gamemode=!spectator,x=-46,y=92,z=-46,dx=92,dy=6,dz=92] at @s if block ~ ~ ~ minecraft:water run function gloutonnoir:trou/suc/digerer
