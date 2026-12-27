# Le ventre gargouille de temps en temps, pour ceux qui sont dedans.
schedule function gloutonnoir:trou/gargouillis 17s replace
execute as @a[x=-60,y=6,z=-60,dx=120,dy=218,dz=120] at @s run playsound minecraft:block.bubble_column.whirlpool_ambient ambient @s ~ ~-6 ~ 1.4 0.5
execute as @a[x=-60,y=6,z=-60,dx=120,dy=218,dz=120] at @s run playsound minecraft:entity.slime.squish ambient @s ~ ~-8 ~ 1 0.3
