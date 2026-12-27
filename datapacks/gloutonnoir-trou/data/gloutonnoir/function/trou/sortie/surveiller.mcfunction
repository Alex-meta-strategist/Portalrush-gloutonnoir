# Dans le conduit, on glisse doucement. Dans l'anneau, on passe.
effect give @a[x=-3,y=9,z=-3,dx=6,dy=17,dz=6] minecraft:slow_falling 1 0 true
particle minecraft:end_rod 0 12.4 -12.5 1.6 1.6 .1 0.01 6 normal @a[distance=..48]
execute as @a[gamemode=!spectator,x=-3,y=9,z=-13,dx=5,dy=7,dz=0] at @s run function gloutonnoir:trou/sortie/passer
