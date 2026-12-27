# Attend que plus personne ne soit dans le conduit, puis se referme.
execute if entity @a[x=-3,y=12,z=-3,dx=6,dy=15,dz=6] run return run schedule function gloutonnoir:trou/goulot/fermer 2s replace
execute unless loaded 0 26 0 run return run schedule function gloutonnoir:trou/goulot/fermer 5s replace
fill -2 25 -2 1 26 1 minecraft:light_blue_concrete replace minecraft:air
execute if score #ouvert gloutonnoir.trou.var matches 1 run playsound minecraft:entity.slime.squish block @a[x=0.5,y=20,z=0.5,distance=..48] 0.5 26 0.5 1.6 0.5
scoreboard players set #ouvert gloutonnoir.trou.var 0
